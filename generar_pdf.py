from reportlab.platypus import (
    SimpleDocTemplate,
    Paragraph,
    Spacer,
    Image,
    PageBreak
)

from reportlab.lib.styles import getSampleStyleSheet
from reportlab.lib.enums import TA_CENTER
from reportlab.lib.units import cm

import xml.etree.ElementTree as ET
from datetime import datetime

import os
import glob

# ======================================
# RUTAS
# ======================================

BASE = os.path.dirname(os.path.abspath(__file__))

OUTPUT_XML = os.path.join(BASE, "output.xml")

CARPETA_IMAGENES = os.path.join(
    BASE,
    "evidencias",
    "screenshots"
)

CARPETA_REPORTES = os.path.join(
    BASE,
    "reportes"
)

# Crear carpeta reportes si no existe
os.makedirs(CARPETA_REPORTES, exist_ok=True)

# ======================================
# ESTILOS
# ======================================

styles = getSampleStyleSheet()

titulo = styles["Title"]
titulo.alignment = TA_CENTER

subtitulo = styles["Heading2"]

texto = styles["BodyText"]


# ======================================
# LEER OUTPUT.XML
# ======================================

tree = ET.parse(OUTPUT_XML)
root = tree.getroot()

casos = []

for test in root.iter("test"):

    nombre = test.attrib["name"]

    status = test.find("status")

    estado = status.attrib.get("status", "DESCONOCIDO")

    inicio = status.attrib.get("starttime", "No disponible")

    fin = status.attrib.get("endtime", "No disponible")

    casos.append({
        "nombre": nombre,
        "estado": estado,
        "inicio": inicio,
        "fin": fin
    })


print("Casos encontrados:", len(casos))
# ======================================
# FUNCIÓN PARA CREAR UN PDF
# ======================================

def generar_pdf(caso):

    # Nombre del archivo PDF
    nombre_pdf = caso["nombre"].replace(" ", "_").replace("-", "")
    ruta_pdf = os.path.join(CARPETA_REPORTES, nombre_pdf + ".pdf")

    # Crear documento
    doc = SimpleDocTemplate(ruta_pdf)

    elementos = []

    # ==========================
    # PORTADA
    # ==========================

    elementos.append(Spacer(1, 3 * cm))

    elementos.append(
        Paragraph(
            "Evidencia de pruebas automatizadas",
            titulo
        )
    )

    elementos.append(Spacer(1, 1 * cm))

    elementos.append(
        Paragraph(
            f"<b>Caso de prueba:</b><br/>{caso['nombre']}",
            texto
        )
    )

    elementos.append(Spacer(1, 0.5 * cm))

    elementos.append(
        Paragraph(
            f"<b>Estado:</b> {caso['estado']}",
            texto
        )
    )

    elementos.append(Spacer(1, 0.5 * cm))

    elementos.append(
        Paragraph(
            f"<b>Inicio:</b><br/>{caso['inicio']}",
            texto
        )
    )

    elementos.append(Spacer(1, 0.5 * cm))

    elementos.append(
        Paragraph(
            f"<b>Fin:</b><br/>{caso['fin']}",
            texto
        )
    )

    elementos.append(Spacer(1, 0.5 * cm))

    elementos.append(
        Paragraph(
            f"Generado: {datetime.now().strftime('%d/%m/%Y %H:%M:%S')}",
            texto
        )
    )

    elementos.append(PageBreak())
        # ==========================
    # BUSCAR IMAGEN DEL CASO
    # ==========================

    elementos.append(
        Paragraph("Evidencia de la prueba", subtitulo)
    )

    elementos.append(Spacer(1, 0.5 * cm))

    # Buscar una imagen cuyo nombre empiece con CP01, CP02, etc.
    codigo = caso["nombre"].split(" ")[0]

    imagenes = glob.glob(
        os.path.join(CARPETA_IMAGENES, codigo + "*.png")
    )

    if len(imagenes) > 0:

        imagen = imagenes[0]

        elementos.append(
            Image(
                imagen,
                width=16 * cm,
                height=9 * cm
            )
        )

        fecha = datetime.fromtimestamp(
            os.path.getmtime(imagen)
        )

        elementos.append(Spacer(1, 0.5 * cm))

        elementos.append(
            Paragraph(
                "Hora de la evidencia: "
                + fecha.strftime("%d/%m/%Y %H:%M:%S"),
                texto
            )
        )

    else:

        elementos.append(
            Paragraph(
                "No se encontró captura para este caso.",
                texto
            )
        )

    elementos.append(PageBreak())

    # ==========================
    # RESULTADO FINAL
    # ==========================

    elementos.append(
        Paragraph(
            "Resultado de la ejecución",
            subtitulo
        )
    )

    elementos.append(Spacer(1, 1 * cm))

    elementos.append(
        Paragraph(
            f"<b>Estado Final:</b> {caso['estado']}",
            texto
        )
    )

    elementos.append(Spacer(1, 1 * cm))

    if caso["estado"] == "PASS":

        mensaje = """
        La prueba automatizada se ejecutó correctamente
        y obtuvo el resultado esperado.
        """

    else:

        mensaje = """
        La prueba automatizada presentó errores durante
        su ejecución. Revisar la evidencia y el reporte
        de Robot Framework.
        """

    elementos.append(
        Paragraph(
            mensaje,
            texto
        )
    )

    # ==========================
    # GUARDAR PDF
    # ==========================

    doc.build(elementos)

    print(f"PDF generado: {ruta_pdf}")
    # ======================================
# GENERAR TODOS LOS PDF
# ======================================

print("\n===================================")
print("Generando reportes PDF...")
print("===================================\n")

for caso in casos:

    try:

        generar_pdf(caso)

    except Exception as e:

        print(f"Error al generar el PDF de {caso['nombre']}")
        print(e)

print("\n===================================")
print("Proceso finalizado.")
print(f"Se generaron {len(casos)} reportes.")
print("Los archivos se encuentran en la carpeta:")
print(CARPETA_REPORTES)
print("===================================\n")
