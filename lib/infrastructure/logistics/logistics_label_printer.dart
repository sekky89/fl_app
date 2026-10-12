import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

/// Opens the platform print dialog for destination labels without confirming physical delivery.
Future<void> printLogisticsLabel({
  required String partner,
  required String item,
  required String destination,
  required int copies,
}) async {
  if (copies < 1 || copies > 100) throw ArgumentError.value(copies, 'copies');
  final font = await PdfGoogleFonts.notoSansJPRegular();
  final document = pw.Document();
  for (var index = 0; index < copies; index++) {
    document.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a6,
        theme: pw.ThemeData.withFont(base: font),
        build: (_) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(destination, style: const pw.TextStyle(fontSize: 26)),
            pw.SizedBox(height: 16),
            pw.Text(item, style: const pw.TextStyle(fontSize: 18)),
            pw.SizedBox(height: 12),
            pw.Text(partner),
            pw.Spacer(),
            pw.Text('${index + 1} / $copies'),
          ],
        ),
      ),
    );
  }
  final bytes = await document.save();
  await Printing.layoutPdf(name: 'sorting-labels.pdf', onLayout: (_) async => bytes);
}
