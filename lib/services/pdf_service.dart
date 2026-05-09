import 'dart:io';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/tech_model.dart';

class PdfService {
  static Future<void> generateAndPrintTechPdf(TechModel tech) async {
    final pdf = pw.Document();

    // 🚩 Professional Fonts
    final ttf = await PdfGoogleFonts.robotoRegular();
    final ttfBold = await PdfGoogleFonts.robotoBold();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return [
            // 🛡️ Header
            pw.Header(
              level: 0,
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    'TI RELATED HUB - LEARNING GUIDE',
                    style: pw.TextStyle(
                      font: ttfBold,
                      fontSize: 12,
                      color: PdfColors.blueGrey700,
                    ),
                  ),
                  pw.Text(
                    'TechInfo Hub App',
                    style: pw.TextStyle(
                      font: ttf,
                      fontSize: 10,
                      color: PdfColors.grey,
                    ),
                  ),
                ],
              ),
            ),
            pw.SizedBox(height: 20),

            // 🏷️ Tech Title
            pw.Text(
              tech.title.toUpperCase(),
              style: pw.TextStyle(
                font: ttfBold,
                fontSize: 24,
                color: PdfColors.blue800,
              ),
            ),
            pw.SizedBox(height: 8),
            pw.Text(
              tech.description,
              style: pw.TextStyle(
                font: ttf,
                fontSize: 14,
                color: PdfColors.blueGrey800,
              ),
            ),
            pw.SizedBox(height: 10),
            pw.Divider(thickness: 2, color: PdfColors.blueAccent700),
            pw.SizedBox(height: 20),

            // 📖 Pages Content
            for (var page in tech.pages) ...[
              pw.Padding(
                padding: const pw.EdgeInsets.symmetric(vertical: 10),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      page.title,
                      style: pw.TextStyle(
                        font: ttfBold,
                        fontSize: 18,
                        color: PdfColors.blue900,
                      ),
                    ),
                    pw.SizedBox(height: 8),
                    pw.Text(
                      page.summary,
                      style: pw.TextStyle(
                        font: ttf,
                        fontSize: 13,
                        lineSpacing: 1.5,
                      ),
                    ),
                    pw.SizedBox(height: 10),
                    for (var point in page.points)
                      pw.Bullet(
                        text: point,
                        style: pw.TextStyle(font: ttf, fontSize: 12),
                        bulletSize: 2,
                        margin: const pw.EdgeInsets.only(top: 4, left: 10),
                      ),
                    if (page.codeExample != null) ...[
                      pw.SizedBox(height: 10),
                      pw.Container(
                        width: double.infinity,
                        padding: const pw.EdgeInsets.all(12),
                        decoration: pw.BoxDecoration(
                          color: PdfColors.grey200,
                          borderRadius: const pw.BorderRadius.all(
                            pw.Radius.circular(8),
                          ),
                          border: pw.Border.all(color: PdfColors.grey400),
                        ),
                        child: pw.Text(
                          page.codeExample!,
                          style: pw.TextStyle(
                            font: ttf,
                            fontSize: 10,
                            color: PdfColors.blueGrey900,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              pw.SizedBox(height: 15),
            ],

            // 🏁 Footer
            pw.SizedBox(height: 20),
            pw.Divider(color: PdfColors.grey400),
            pw.Text(
              'Thank you for learning with TechInfo Hub!',
              style: pw.TextStyle(
                font: ttf,
                fontSize: 10,
                color: PdfColors.grey700,
              ),
            ),
          ];
        },
      ),
    );

    // 🚀 Print or Save
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }
}
