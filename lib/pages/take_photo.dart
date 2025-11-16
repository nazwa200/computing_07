import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'preview_photo.dart';

class TakePhotoPage extends StatefulWidget {
  const TakePhotoPage({super.key});

  @override
  State<TakePhotoPage> createState() => _TakePhotoPageState();
}

class _TakePhotoPageState extends State<TakePhotoPage> {
  // Palet
  static const _bg = Color(0xFFDDDACB);
  static const _accent = Color(0xFFA18B66);

  CameraController? _controller;
  List<CameraDescription> _cameras = [];
  bool _loading = true;
  bool _busy = false;
  int _index = 0; // 0 = back, 1 = front

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras.isEmpty) {
        setState(() => _loading = false);
        return;
      }
      _index = _cameras.any((c) => c.lensDirection == CameraLensDirection.back)
          ? _cameras.indexWhere(
              (c) => c.lensDirection == CameraLensDirection.back,
            )
          : 0;
      await _startController(_cameras[_index]);
    } catch (_) {
      setState(() => _loading = false);
    }
  }

  Future<void> _startController(CameraDescription cam) async {
    final ctrl = CameraController(
      cam,
      ResolutionPreset.high,
      enableAudio: false,
    );
    await ctrl.initialize();
    setState(() {
      _controller = ctrl;
      _loading = false;
    });
  }

  Future<void> _switchCamera() async {
    if (_cameras.length < 2) return;
    setState(() => _loading = true);
    _index = (_index + 1) % _cameras.length;
    await _controller?.dispose();
    await _startController(_cameras[_index]);
  }

  Future<void> _takeShot() async {
    if (_controller == null || !_controller!.value.isInitialized || _busy)
      return;
    setState(() => _busy = true);
    try {
      final file = await _controller!.takePicture();
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PreviewPhotoPage(imagePath: file.path),
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme);

    return Theme(
      data: Theme.of(context).copyWith(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.black, // biar preview fokus
        textTheme: t,
      ),
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: AspectRatio(
              aspectRatio: 9 / 19.5, // frame ponsel rounded seperti mock
              child: ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: _loading
                    ? const ColoredBox(
                        color: Colors.black,
                        child: Center(child: CircularProgressIndicator()),
                      )
                    : Stack(
                        children: [
                          // Camera preview
                          Positioned.fill(
                            child:
                                _controller != null &&
                                    _controller!.value.isInitialized
                                ? CameraPreview(_controller!)
                                : const ColoredBox(color: Colors.black),
                          ),

                          // Header: back, title center, switch kanan
                          Positioned(
                            left: 12,
                            right: 12,
                            top: 8,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                  onPressed: () => Navigator.pop(context),
                                  color: Colors.white,
                                  icon: const Icon(
                                    Icons.arrow_back_ios_new_rounded,
                                  ),
                                ),
                                Text(
                                  'Deteksi Penyakit',
                                  style: t.titleMedium?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                IconButton(
                                  onPressed: _switchCamera,
                                  color: Colors.white,
                                  icon: const Icon(Icons.cameraswitch_rounded),
                                ),
                              ],
                            ),
                          ),

                          // Panel bawah coklat + tombol
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: Container(
                              padding: const EdgeInsets.fromLTRB(
                                28,
                                14,
                                28,
                                18,
                              ),
                              decoration: const BoxDecoration(
                                color: _accent,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(0),
                                  topRight: Radius.circular(0),
                                  bottomLeft: Radius.circular(18),
                                  bottomRight: Radius.circular(18),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  // tombol galeri (opsional)
                                  _RoundIconButton(
                                    icon: Icons.photo_library_rounded,
                                    onTap: () {
                                      // TODO: buka galeri jika diperlukan
                                    },
                                  ),
                                  // shutter
                                  GestureDetector(
                                    onTap: _takeShot,
                                    child: Container(
                                      width: 76,
                                      height: 76,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 4,
                                        ),
                                      ),
                                      alignment: Alignment.center,
                                      child: Container(
                                        width: 58,
                                        height: 58,
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                  ),
                                  // info
                                  _RoundIconButton(
                                    icon: Icons.info_outline_rounded,
                                    onTap: () {
                                      // TODO: tampilkan tips memotret
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Tips: foto satu daun dengan fokus tajam & pencahayaan cukup.',
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: onTap,
      radius: 28,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 1.6),
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }
}
