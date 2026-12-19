import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
void main() => runApp(const MaterialApp(home: Game(), debugShowCheckedModeBanner: false));
class Game extends StatefulWidget {
  const Game({super.key});
  @override State<Game> createState() => _GameState();
}
class _GameState extends State<Game> {
  int vida = 100;
  int balas = 30;
  bool vivo = true;
  void disparar() {
    if (!vivo || balas <= 0) return;
    setState(() => balas--);
    HapticFeedback.heavyImpact();
    SystemSound.play(SystemSoundType.click);
  }
  void recibirDano() {
    if (!vivo) return;
    setState(() {
      vida -= 20;
      if (vida <= 0) { vida = 0; vivo = false; }
    });
    HapticFeedback.vibrate();
  }
  void revivir() {
    setState(() { vida = 100; balas = 30; vivo = true; });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: vivo ? Colors.black : Colors.red.shade900,
      body: Stack(children: [
        const Center(child: Icon(Icons.add, color: Colors.white, size: 60)),
        Positioned(top: 50, left: 20, child: Text('VIDA $vida', style: const TextStyle(color: Colors.white, fontSize: 28))),
        Positioned(top: 90, left: 20, child: SizedBox(width: 200, child: LinearProgressIndicator(value: vida / 100, minHeight: 14))),
        Positioned(top: 50, right: 20, child: Text('BALAS $balas/30', style: const TextStyle(color: Colors.white, fontSize: 24))),
        if (!vivo) const Center(child: Text('ELIMINADO\nVuelve a tu base', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 36))),
        Positioned(bottom: 40, right: 30, child: FloatingActionButton.large(onPressed: disparar, child: const Icon(Icons.gps_fixed))),
        Positioned(bottom: 40, left: 30, child: ElevatedButton(onPressed: recibirDano, child: const Text('Probar dano -20'))),
        if (!vivo) Positioned(bottom: 120, left: 30, child: ElevatedButton(onPressed: revivir, child: const Text('Ya llegue a mi base'))),
      ]),
    );
  }
}
