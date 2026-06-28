import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../widgets/loading_overlay.dart';
import 'no_internet_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;
  bool _canGoBack = false;
  int _loadingProgress = 0;

  static const String _homeUrl = 'https://www.audiotrekking.it/';

  @override
  void initState() {
    super.initState();
    _initWebView();
    _listenConnectivity();
  }

  void _initWebView() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (url) {
            setState(() {
              _isLoading = true;
              _loadingProgress = 0;
            });
          },
          onProgress: (progress) {
            setState(() => _loadingProgress = progress);
          },
          onPageFinished: (url) async {
            final canGoBack = await _controller.canGoBack();
            setState(() {
              _isLoading = false;
              _canGoBack = canGoBack;
            });
          },
          onWebResourceError: (error) {
            setState(() => _isLoading = false);
          },
          onNavigationRequest: (request) {
            // Apri link esterni nel browser di sistema
            if (!request.url.contains('audiotrekking.it')) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(_homeUrl));
  }

  void _listenConnectivity() {
    Connectivity().onConnectivityChanged.listen((result) {
      if (result == ConnectivityResult.none && mounted) {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const NoInternetScreen()),
        );
      }
    });
  }

  Future<bool> _onWillPop() async {
    if (await _controller.canGoBack()) {
      await _controller.goBack();
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              const Icon(Icons.headphones, size: 22),
              const SizedBox(width: 8),
              const Text(
                'AudioTrekking',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              tooltip: 'Ricarica',
              onPressed: () => _controller.reload(),
            ),
            IconButton(
              icon: const Icon(Icons.home_outlined),
              tooltip: 'Home',
              onPressed: () => _controller.loadRequest(Uri.parse(_homeUrl)),
            ),
          ],
          bottom: _isLoading
              ? PreferredSize(
                  preferredSize: const Size.fromHeight(3),
                  child: LinearProgressIndicator(
                    value: _loadingProgress / 100,
                    backgroundColor: Colors.green.shade800,
                    color: Colors.white,
                    minHeight: 3,
                  ),
                )
              : null,
        ),
        body: Stack(
          children: [
            WebViewWidget(controller: _controller),
            if (_isLoading && _loadingProgress < 30)
              const LoadingOverlay(),
          ],
        ),
        // Barra di navigazione in basso
        bottomNavigationBar: BottomAppBar(
          color: const Color(0xFF2E7D32),
          height: 52,
          padding: EdgeInsets.zero,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                onPressed: _canGoBack
                    ? () async {
                        if (await _controller.canGoBack()) {
                          await _controller.goBack();
                        }
                      }
                    : null,
                tooltip: 'Indietro',
              ),
              IconButton(
                icon: const Icon(Icons.home, color: Colors.white),
                onPressed: () =>
                    _controller.loadRequest(Uri.parse(_homeUrl)),
                tooltip: 'Home',
              ),
              IconButton(
                icon: const Icon(Icons.refresh, color: Colors.white),
                onPressed: () => _controller.reload(),
                tooltip: 'Ricarica',
              ),
              IconButton(
                icon: const Icon(Icons.share, color: Colors.white),
                onPressed: () async {
                  final url = await _controller.currentUrl();
                  if (url != null) {
                    // Condividi URL corrente
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Link copiato: $url')),
                    );
                  }
                },
                tooltip: 'Condividi',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
