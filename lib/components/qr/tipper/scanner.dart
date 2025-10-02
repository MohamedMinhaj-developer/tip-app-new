import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/state/tip/tip_bloc.dart' as tip_bloc;
import 'package:tipapp/utils/utils.dart';

class Scanner extends StatefulWidget {
  const Scanner({super.key});

  @override
  State<Scanner> createState() => _ScannerState();
}

class _ScannerState extends State<Scanner> with RouteAware {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  late final QRViewController controller;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      routeObserver.subscribe(this, ModalRoute.of(context) as PageRoute);
      context.read<tip_bloc.TipBloc>().add(tip_bloc.Reset());
    });
    super.initState();
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    controller.dispose();
    super.dispose();
  }

  @override
  void didPopNext() {
    super.didPopNext();
    context.read<tip_bloc.TipBloc>().add(tip_bloc.Reset());
    controller.resumeCamera();
  }

  void _onQRViewCreated(QRViewController controller) {
    this.controller = controller;
    this.controller.scannedDataStream.listen((scanData) {
      if (!context.mounted) return;
      final tipBloc = context.read<tip_bloc.TipBloc>();
      if (tipBloc.state.scannedUserKeycloakId != null) return;
      String scannedKeycloakId = scanData.code ?? '';
      if (scannedKeycloakId.contains("http")) {
        scannedKeycloakId = scannedKeycloakId.split("/").last;
      }
      if (scannedKeycloakId.isNotEmpty && context.mounted) {
        this.controller.pauseCamera();
        tipBloc.add(tip_bloc.SetScannedUserKeycloakId(scannedKeycloakId));
        Navigator.pushNamed(context, Routes.postQrScan);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = screenWidth * 0.6;
    return SizedBox(
      height: size,
      width: size,
      child: QRView(
        key: qrKey,
        onQRViewCreated: _onQRViewCreated,
        overlay: QrScannerOverlayShape(
          borderColor: Colors.red,
          borderRadius: 10,
          borderLength: 30,
          borderWidth: 10,
          cutOutSize: 300,
        ),
      ),
    );
  }
}
