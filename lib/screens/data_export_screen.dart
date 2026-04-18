import 'package:flutter/material.dart';

// ============================================================
// EcoTrack – Data Export Screen (Screen 48)
// ============================================================

class DataExportScreen extends StatefulWidget {
  const DataExportScreen({super.key});
  @override
  State<DataExportScreen> createState() => _DataExportScreenState();
}

class _DataExportScreenState extends State<DataExportScreen> {
  static const Color _primaryGreen = Color(0xFF386641);
  static const Color _darkGreen    = Color(0xFF2D5236);
  static const Color _bgLight      = Color(0xFFF2F8F2);
  static const Color _white        = Color(0xFFFFFFFF);

  String _format = 'PDF';
  String _range  = 'month';
  bool _includeCharts  = true;
  bool _includeDetails = true;
  bool _exporting = false;
  bool _done = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: SafeArea(child: Column(children: [
        Container(color: _white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(children: [
            GestureDetector(onTap: () => Navigator.of(context).pop(),
              child: const Row(children: [
                Icon(Icons.arrow_back_ios_new, size: 16, color: _primaryGreen),
                SizedBox(width: 4),
                Text('Quay lại', style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                    color: _primaryGreen, fontWeight: FontWeight.w500)),
              ])),
            const Spacer(),
            const Text('Xuất dữ liệu', style: TextStyle(fontFamily: 'Inter',
                fontSize: 16, fontWeight: FontWeight.w700, color: _darkGreen)),
            const Spacer(),
            const SizedBox(width: 64),
          ])),

        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (_done) ...[
              Center(child: Column(children: [
                const SizedBox(height: 30),
                Container(width: 100, height: 100,
                  decoration: BoxDecoration(color: const Color(0xFFE8F5E9), shape: BoxShape.circle),
                  child: const Center(child: Text('📄', style: TextStyle(fontSize: 52)))),
                const SizedBox(height: 20),
                const Text('Xuất thành công!', style: TextStyle(fontFamily: 'Inter',
                    fontSize: 22, fontWeight: FontWeight.w900, color: _darkGreen)),
                const SizedBox(height: 8),
                const Text('Tệp báo cáo đã được tạo.\nKiểm tra thư mục Tải xuống.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontFamily: 'Inter', fontSize: 14,
                        color: Color(0xFF666666), height: 1.5)),
                const SizedBox(height: 24),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.share_rounded, size: 18, color: Colors.white),
                    label: const Text('Chia sẻ', style: TextStyle(fontFamily: 'Inter',
                        fontWeight: FontWeight.w700, color: Colors.white)),
                    style: ElevatedButton.styleFrom(backgroundColor: _primaryGreen,
                        elevation: 0, shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12))),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton.icon(
                    onPressed: () => setState(() => _done = false),
                    icon: const Icon(Icons.refresh_rounded, size: 18, color: _primaryGreen),
                    label: const Text('Xuất lại', style: TextStyle(fontFamily: 'Inter',
                        fontWeight: FontWeight.w700, color: _primaryGreen)),
                    style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: _primaryGreen),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  ),
                ]),
              ])),
            ] else ...[
              // Format
              _sectionLabel('ĐỊNH DẠNG'),
              const SizedBox(height: 8),
              Row(children: [
                _formatBtn('PDF', Icons.picture_as_pdf_rounded, const Color(0xFFE53935)),
                const SizedBox(width: 10),
                _formatBtn('CSV', Icons.table_chart_rounded, const Color(0xFF4CAF50)),
                const SizedBox(width: 10),
                _formatBtn('Excel', Icons.grid_on_rounded, const Color(0xFF1976D2)),
              ]),
              const SizedBox(height: 20),

              // Date range
              _sectionLabel('KHOẢNG THỜI GIAN'),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(14),
                    boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)]),
                child: Column(children: [
                  _rangeOption('week', '7 ngày gần đây'),
                  const Divider(color: Color(0xFFF5F5F5), height: 1),
                  _rangeOption('month', '30 ngày gần đây'),
                  const Divider(color: Color(0xFFF5F5F5), height: 1),
                  _rangeOption('quarter', '3 tháng gần đây'),
                  const Divider(color: Color(0xFFF5F5F5), height: 1),
                  _rangeOption('year', 'Cả năm 2025'),
                  const Divider(color: Color(0xFFF5F5F5), height: 1),
                  _rangeOption('all', 'Toàn bộ dữ liệu'),
                ]),
              ),
              const SizedBox(height: 20),

              // Options
              _sectionLabel('TÙY CHỌN'),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(color: _white, borderRadius: BorderRadius.circular(14),
                    boxShadow: const [BoxShadow(color: Color(0x08000000), blurRadius: 6)]),
                child: Column(children: [
                  _toggleOpt('Bao gồm biểu đồ', 'Hình ảnh trực quan hóa dữ liệu',
                      _includeCharts, (v) => setState(() => _includeCharts = v)),
                  const Divider(color: Color(0xFFF5F5F5), height: 1),
                  _toggleOpt('Chi tiết từng hoạt động', 'Bảng đầy đủ tất cả nhật ký',
                      _includeDetails, (v) => setState(() => _includeDetails = v)),
                ]),
              ),
              const SizedBox(height: 24),

              // Preview
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(12)),
                child: Row(children: [
                  const Icon(Icons.info_outline_rounded, color: Color(0xFF9E9E9E), size: 18),
                  const SizedBox(width: 8),
                  Expanded(child: Text(
                    'Báo cáo $_format · ${_rangeLabel()} · '
                    '${_includeCharts ? 'có biểu đồ' : 'không biểu đồ'}',
                    style: const TextStyle(fontFamily: 'Inter',
                        fontSize: 12, color: Color(0xFF666666)))),
                ]),
              ),
              const SizedBox(height: 24),

              SizedBox(width: double.infinity, height: 56,
                child: ElevatedButton.icon(
                  onPressed: _exporting ? null : () async {
                    setState(() => _exporting = true);
                    await Future.delayed(const Duration(seconds: 2));
                    if (mounted) setState(() { _exporting = false; _done = true; });
                  },
                  icon: _exporting
                      ? const SizedBox(width: 18, height: 18,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                      : const Icon(Icons.download_rounded, color: Colors.white),
                  label: Text(_exporting ? 'Đang xuất...' : 'Xuất báo cáo',
                      style: const TextStyle(fontFamily: 'Inter',
                          fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                  style: ElevatedButton.styleFrom(backgroundColor: _primaryGreen,
                      elevation: 0, shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28))),
                )),
            ],
          ]),
        )),
      ])),
    );
  }

  String _rangeLabel() {
    switch (_range) {
      case 'week': return '7 ngày';
      case 'month': return '30 ngày';
      case 'quarter': return '3 tháng';
      case 'year': return '2025';
      default: return 'Tất cả';
    }
  }

  Widget _sectionLabel(String t) => Text(t, style: const TextStyle(fontFamily: 'Inter',
      fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF9E9E9E), letterSpacing: 1));

  Widget _formatBtn(String fmt, IconData icon, Color color) => Expanded(child: GestureDetector(
    onTap: () => setState(() => _format = fmt),
    child: AnimatedContainer(duration: const Duration(milliseconds: 180),
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: _format == fmt ? color.withAlpha(26) : _white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _format == fmt ? color : const Color(0xFFE0E0E0),
            width: _format == fmt ? 2 : 1)),
      child: Column(children: [
        Icon(icon, color: _format == fmt ? color : const Color(0xFF9E9E9E), size: 24),
        const SizedBox(height: 4),
        Text(fmt, style: TextStyle(fontFamily: 'Inter', fontSize: 12,
            fontWeight: FontWeight.w700,
            color: _format == fmt ? color : const Color(0xFF9E9E9E))),
      ])),
  ));

  Widget _rangeOption(String val, String label) => InkWell(
    onTap: () => setState(() => _range = val),
    child: Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(children: [
        Expanded(child: Text(label, style: const TextStyle(fontFamily: 'Inter',
            fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF3D3D3D)))),
        AnimatedContainer(duration: const Duration(milliseconds: 180),
          width: 20, height: 20,
          decoration: BoxDecoration(shape: BoxShape.circle,
            color: _range == val ? _primaryGreen : _white,
            border: Border.all(color: _range == val ? _primaryGreen : const Color(0xFFCFCFCF), width: 2)),
          child: _range == val
              ? const Icon(Icons.check_rounded, color: Colors.white, size: 12) : null),
      ])),
  );

  Widget _toggleOpt(String label, String sub, bool val, ValueChanged<bool> cb) =>
      Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: const TextStyle(fontFamily: 'Inter', fontSize: 14,
                fontWeight: FontWeight.w500, color: Color(0xFF3D3D3D))),
            Text(sub, style: const TextStyle(fontFamily: 'Inter',
                fontSize: 11, color: Color(0xFF9E9E9E))),
          ])),
          Switch(value: val, onChanged: cb,
              activeThumbColor: _primaryGreen, activeTrackColor: const Color(0xFFA5D6A7)),
        ]));
}
