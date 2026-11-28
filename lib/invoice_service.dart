import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class InvoiceService {
  static Future<void> printBooking(Map<String, dynamic> booking, {String shopName = 'HOUSE OF BRIDAL'}) async {
    final doc = pw.Document();
    final total = double.tryParse(booking['total']?.toString() ?? '0') ?? 0;
    final advance = double.tryParse(booking['advance']?.toString() ?? '0') ?? 0;
    final balance = total - advance;
    doc.addPage(pw.Page(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(36),
      build: (context) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(shopName, style: pw.TextStyle(fontSize: 23, fontWeight: pw.FontWeight.bold)),
          pw.Text('Rental / Sales Invoice', style: const pw.TextStyle(fontSize: 12, color: PdfColors.grey700)),
          pw.SizedBox(height: 22),
          pw.Divider(),
          pw.Text('Invoice: ' + (booking['id']?.toString() ?? '-')),
          pw.Text('Customer: ' + (booking['customer']?.toString() ?? '-')),
          pw.Text('Phone: ' + (booking['phone']?.toString() ?? '-')),
          pw.Text('Outfit / Item: ' + (booking['outfit']?.toString() ?? '-')),
          pw.Text('Pickup: ' + (booking['pickup']?.toString() ?? '-') + '     Return: ' + (booking['return']?.toString() ?? '-')),
          pw.SizedBox(height: 18),
          pw.Table.fromTextArray(
            headers: ['Description', 'Amount'],
            data: [
              ['Booking total', 'INR ' + total.toStringAsFixed(2)],
              ['Advance received', 'INR ' + advance.toStringAsFixed(2)],
              ['Balance due', 'INR ' + balance.toStringAsFixed(2)],
            ],
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            border: pw.TableBorder.all(color: PdfColors.grey400),
            cellPadding: const pw.EdgeInsets.all(9),
          ),
          pw.Spacer(),
          pw.Text('Thank you for choosing ' + shopName + '.'),
          pw.SizedBox(height: 8),
          pw.Text('This is a computer-generated invoice.', style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey)),
        ],
      ),
    ));
    await Printing.layoutPdf(onLayout: (_) async => doc.save());
  }
}