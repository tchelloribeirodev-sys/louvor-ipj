import re
import zipfile
from pathlib import Path
import xml.etree.ElementTree as ET

ACORDE_RE = re.compile(r"^[A-G][#b]?(?:m|maj|min|dim|aug|sus|add|M|\d|[#b+()\-])*(?:/[A-G][#b]?)?$")
SECAO_RE = re.compile(r"^\s*\[.*\]\s*$")
TOKEN_RE = re.compile(r"\S+")

def eh_linha_de_acordes(linha: str) -> bool:
    t = linha.strip()
    if not t:
        return False
    return all(ACORDE_RE.match(tok) for tok in t.split())

def duas_linhas_para_inline(texto: str) -> str:
    linhas = texto.splitlines()
    out = []
    i = 0
    while i < len(linhas):
        l = linhas[i]
        if not eh_linha_de_acordes(l):
            out.append(l)
            i += 1
            continue

        prox = linhas[i + 1] if i + 1 < len(linhas) else None
        tem_letra = (
            prox is not None
            and prox.strip() != ""
            and not eh_linha_de_acordes(prox)
            and not SECAO_RE.match(prox)
        )

        if not tem_letra:
            out.append(TOKEN_RE.sub(lambda m: f"[{m.group(0)}]", l))
            i += 1
            continue

        letra = prox
        matches = list(TOKEN_RE.finditer(l))
        for m in reversed(matches):
            idx = m.start()
            if len(letra) < idx:
                letra = letra.ljust(idx)
            letra = letra[:idx] + f"[{m.group(0)}]" + letra[idx:]
        out.append(letra.rstrip())
        i += 2

    return "\n".join(out)

def ler_docx_texto(docx_bytes: bytes) -> str:
    with zipfile.ZipFile(io.BytesIO(docx_bytes)) as zf:
        xml_content = zf.read("word/document.xml")
    root = ET.fromstring(xml_content)
    ns = {"w": "http://schemas.openxmlformats.org/wordprocessingml/2006/main"}
    paragrafos = []
    for p in root.findall(".//w:body/w:p", ns):
        partes = []
        for elem in p.iter():
            tag = elem.tag.split("}")[-1]
            if tag == "t" and elem.text:
                partes.append(elem.text)
            elif tag == "tab":
                partes.append("    ")
            elif tag == "br":
                partes.append("\n")
        paragrafos.append("".join(partes))
    return "\n".join(paragrafos)

def sql_escape(val: str) -> str:
    return "'" + val.replace("'", "''") + "'"

import io

def gerar_sql_de_zip(zip_path: str, saida_sql: str, categoria: str = "Cânticos"):
    inserts = []
    with zipfile.ZipFile(zip_path, "r") as zf:
        for nome in sorted(zf.namelist()):
            if not nome.lower().endswith(".docx"):
                continue
            base = Path(nome).stem
            # Ex.: "Tu És o Meu Deus (B)" -> tenta extrair tom entre parênteses no final se for nota válida
            tom_match = re.search(r"\(([A-G][#b]?m?)\)\s*$", base)
            tom = tom_match.group(1) if tom_match else "C"
            titulo = re.sub(r"\s*\([A-G][#b]?m?\)\s*$", "", base).strip()

            bruto = ler_docx_texto(zf.read(nome))
            cifra_inline = duas_linhas_para_inline(bruto).strip()

            inserts.append(
                f"INSERT INTO public.musicas (categoria, titulo, artista, tom, cifra)\n"
                f"VALUES ({sql_escape(categoria)}, {sql_escape(titulo)}, '', {sql_escape(tom)}, {sql_escape(cifra_inline)});"
            )

    Path(saida_sql).write_text("\n\n".join(inserts) + "\n", encoding="utf-8")
    print(f"Gerados {len(inserts)} inserts em {saida_sql}")

if __name__ == "__main__":
    gerar_sql_de_zip("Doc Canticos.zip", "importar_canticos.sql")