import 'package:absensi/core/core.dart';
import 'package:absensi/data/model/request/provision/provision_request_model.dart';
import 'package:absensi/data/model/response/provision/provision_response_model.dart';
import 'package:absensi/presentation/bloc/provision/provision_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeviceSetupPage extends StatefulWidget {
  const DeviceSetupPage({super.key});

  @override
  State<DeviceSetupPage> createState() => _DeviceSetupPageState();
}

class _DeviceSetupPageState extends State<DeviceSetupPage> {
  final ssidC = TextEditingController();
  final passC = TextEditingController();
  late final TextEditingController apiC =
      TextEditingController(text: Variables.baseUrl);
  final keyC = TextEditingController();
  final pinC = TextEditingController();

  late final ProvisionBloc _bloc;
  bool _showPass = false;

  @override
  void initState() {
    super.initState();
    _bloc = context.read<ProvisionBloc>();
    _bloc.add(const ProvisionEvent.reset()); // mulai bersih
  }

  @override
  void dispose() {
    // Putuskan BLE begitu halaman ditutup
    if (!_bloc.isClosed) _bloc.add(const ProvisionEvent.reset());

    ssidC.dispose();
    passC.dispose();
    apiC.dispose();
    keyC.dispose();
    pinC.dispose();
    super.dispose();
  }

  Widget _title(String text) => Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      );

  Widget _hint(String text) => Text(
        text,
        style: const TextStyle(fontSize: 12, color: AppColors.gray),
      );

  Widget _banner(String message, {required bool error}) {
    final color = error ? Colors.red : Colors.green;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color),
      ),
      child: Text(message, style: TextStyle(color: color)),
    );
  }

  /// Pesan di atas layar: merah untuk kegagalan, hijau untuk berhasil
  Widget? _messageOf(ProvisionState state) {
    return state.maybeWhen<Widget?>(
      found: (_, message) =>
          message == null ? null : _banner(message, error: true),
      needPin: (_, message) =>
          message == null ? null : _banner(message, error: true),
      needConfig: (_, message) =>
          message == null ? null : _banner(message, error: true),
      failed: (message) => _banner(message, error: true),
      done: (message) => _banner(message, error: false),
      orElse: () => null,
    );
  }

  Widget _field(
    TextEditingController c,
    String label, {
    bool obscure = false,
    Widget? suffix,
    TextInputType? type,
    bool enabled = true,
    String? helper,
  }) {
    return TextField(
      controller: c,
      obscureText: obscure,
      enabled: enabled,
      keyboardType: type,
      autocorrect: false,
      enableSuggestions: false,
      decoration: InputDecoration(
        labelText: label,
        helperText: helper,
        helperMaxLines: 3,
        suffixIcon: suffix,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  Widget _spinner() => const SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(strokeWidth: 2),
      );

  Widget _deviceTile(BleDeviceModel d) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.stroke),
      ),
      child: ListTile(
        leading: const Icon(Icons.bluetooth, color: AppColors.primary),
        title: Text(
          d.name,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text('Sinyal ${d.rssi} dBm'),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => _bloc.add(ProvisionEvent.select(d)),
      ),
    );
  }

  List<Widget> _scanBlock(List<BleDeviceModel> devices,
      {bool scanning = false}) {
    return [
      _title('1. Cari perangkat'),
      const SpaceHeight(8),
      _hint(
        'Nyalakan ESP32. Perangkat baru langsung masuk mode setup dan LCD '
        'menampilkan PIN. Kalau sudah pernah disetel: tekan EN, lalu tahan '
        'BOOT saat LCD menampilkan "Tahan BOOT utk setup".',
      ),
      const SpaceHeight(12),
      SizedBox(
        height: 48,
        child: ElevatedButton.icon(
          onPressed:
              scanning ? null : () => _bloc.add(const ProvisionEvent.scan()),
          icon: scanning ? _spinner() : const Icon(Icons.bluetooth_searching),
          label: Text(scanning ? 'Mencari...' : 'Cari perangkat'),
        ),
      ),
      const SpaceHeight(12),
      ...devices.map(_deviceTile),
    ];
  }

  List<Widget> _connectingBlock() {
    return const [
      SpaceHeight(48),
      Center(child: CircularProgressIndicator()),
      SpaceHeight(12),
      Center(child: Text('Menyambung ke ESP32...')),
    ];
  }

  List<Widget> _pinBlock(BleDeviceModel device, {bool checking = false}) {
    void submit() => _bloc.add(ProvisionEvent.submitPin(pinC.text.trim()));

    return [
      _title('2. Masukkan PIN'),
      const SpaceHeight(8),
      _hint(
          'Perangkat: ${device.name}. Baca PIN 6 digit yang tampil di LCD ESP32.'),
      const SpaceHeight(12),
      TextField(
        controller: pinC,
        enabled: !checking,
        keyboardType: TextInputType.number,
        maxLength: 6,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onSubmitted: (_) => submit(),
        decoration: InputDecoration(
          labelText: 'PIN',
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      const SpaceHeight(8),
      SizedBox(
        height: 48,
        child: ElevatedButton(
          onPressed: checking ? null : submit,
          child: checking ? _spinner() : const Text('Lanjut'),
        ),
      ),
      TextButton(
        onPressed:
            checking ? null : () => _bloc.add(const ProvisionEvent.cancel()),
        child: const Text('Batal'),
      ),
    ];
  }

  Future<void> _pasteKey() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim();
    if (text == null || text.isEmpty || !mounted) return;
    keyC.text = text;
  }

  List<Widget> _configBlock({bool sending = false}) {
    return [
      _title('3. Setelan perangkat'),
      const SpaceHeight(8),
      _hint(
        'Isi Wi-Fi sekolah dan device key. Device key dibuat di menu '
        '"Perangkat (ESP32)" dan hanya tampil sekali, salin lalu tempel di sini. '
        'Password dan key tidak disimpan di aplikasi.',
      ),
      const SpaceHeight(12),
      _field(ssidC, 'Nama Wi-Fi (SSID)', enabled: !sending),
      const SpaceHeight(12),
      _field(
        passC,
        'Password Wi-Fi',
        obscure: !_showPass,
        enabled: !sending,
        suffix: IconButton(
          tooltip: _showPass ? 'Sembunyikan' : 'Tampilkan',
          icon: Icon(_showPass ? Icons.visibility_off : Icons.visibility),
          onPressed: () => setState(() => _showPass = !_showPass),
        ),
      ),
      const SpaceHeight(12),
      _field(
        apiC,
        'Alamat server',
        type: TextInputType.url,
        enabled: !sending,
        helper: 'Harus bisa dijangkau ESP32, bukan alamat emulator. '
            'Contoh: http://192.168.1.137:8000',
      ),
      const SpaceHeight(12),
      _field(
        keyC,
        'Device key',
        obscure: true,
        enabled: !sending,
        suffix: IconButton(
          tooltip: 'Tempel dari clipboard',
          icon: const Icon(Icons.paste),
          onPressed: sending ? null : _pasteKey,
        ),
      ),
      const SpaceHeight(16),
      SizedBox(
        height: 48,
        child: ElevatedButton(
          onPressed: sending
              ? null
              : () => _bloc.add(
                    ProvisionEvent.send(
                      ProvisionRequestModel(
                        ssid: ssidC.text,
                        pass: passC.text,
                        api: apiC.text,
                        key: keyC.text,
                      ),
                    ),
                  ),
          child: sending ? _spinner() : const Text('Kirim ke ESP32'),
        ),
      ),
      TextButton(
        onPressed:
            sending ? null : () => _bloc.add(const ProvisionEvent.cancel()),
        child: const Text('Batal'),
      ),
    ];
  }

  List<Widget> _doneBlock() {
    return [
      const SpaceHeight(24),
      const Icon(Icons.check_circle, size: 64, color: Colors.green),
      const SpaceHeight(12),
      const Center(
        child: Text(
          'Setelan terkirim',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
      ),
      const SpaceHeight(8),
      _hint(
        'ESP32 menyalakan ulang. Kalau Wi-Fi dan alamat server benar, LCD '
        'menampilkan "WiFi OK" lalu "Tempel kartu". Kalau Wi-Fi gagal, ESP32 '
        'kembali ke mode setup dan menampilkan PIN baru.',
      ),
      const SpaceHeight(16),
      SizedBox(
        height: 48,
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Selesai'),
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Setup ESP32 (BLE)')),
      body: BlocConsumer<ProvisionBloc, ProvisionState>(
        listener: (context, state) {
          state.maybeWhen(
            done: (_) {
              passC.clear();
              keyC.clear();
            },
            needConfig: (_, __) => pinC.clear(),
            orElse: () {},
          );
        },
        builder: (context, state) {
          final content = state.when<List<Widget>>(
            initial: () => _scanBlock(const []),
            scanning: (devices) => _scanBlock(devices, scanning: true),
            found: (devices, _) => _scanBlock(devices),
            connecting: (_) => _connectingBlock(),
            needPin: (device, _) => _pinBlock(device),
            checkingPin: (device) => _pinBlock(device, checking: true),
            needConfig: (_, __) => _configBlock(),
            sending: (_) => _configBlock(sending: true),
            failed: (_) => _scanBlock(const []),
            done: (_) => _doneBlock(),
          );

          final message = _messageOf(state);

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (message != null) message,
              ...content,
            ],
          );
        },
      ),
    );
  }
}
