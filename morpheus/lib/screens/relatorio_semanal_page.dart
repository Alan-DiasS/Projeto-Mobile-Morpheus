import 'package:flutter/material.dart';
import 'dart:math';

// ===========================================
// 1. WIDGET PARA DESENHAR A LINHA DE QUALIDADE
// ===========================================

class WeeklyLinePainter extends CustomPainter {
  final List<double> qualityData; // Dados de qualidade (0 a 100)
  final double maxVisualHeight;

  WeeklyLinePainter(this.qualityData, this.maxVisualHeight);

  @override
  void paint(Canvas canvas, Size size) {
    // Estilo da Linha de qualidade
    final linePaint = Paint()
      ..color = Colors.lightGreenAccent
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    // Estilo dos pontos
    final dotPaint = Paint()
      ..color = Colors.lightGreenAccent
      ..style = PaintingStyle.fill;

    final path = Path();
    
    // Calcula o espaçamento horizontal entre os pontos
    double xStep = size.width / (qualityData.length - 1);

    // Mapeia o valor de qualidade (0-100) para a coordenada Y (0-maxVisualHeight)
    // O eixo Y é invertido (0 = topo, maxVisualHeight = base)
    double getY(double quality) {
      return maxVisualHeight - ((quality / 100.0) * maxVisualHeight);
    }

    // Ponto inicial
    path.moveTo(0, getY(qualityData[0]));

    // Desenha a linha
    for (int i = 1; i < qualityData.length; i++) {
      double x = i * xStep;
      double y = getY(qualityData[i]);
      path.lineTo(x, y); 
    }
    
    canvas.drawPath(path, linePaint);

    // Desenha círculos (pontos)
    for (int i = 0; i < qualityData.length; i++) {
      canvas.drawCircle(Offset(i * xStep, getY(qualityData[i])), 3.0, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant WeeklyLinePainter oldDelegate) => true;
}

// ===========================================
// 2. WIDGET PARA DESENHAR CADA BARRA DE HORAS
// ===========================================

class WeeklyBarItemWidget extends StatelessWidget {
  final double value; // Valor das Horas Dormidas (máximo 12)
  final String label;
  final double maxBarHeight = 120.0;
  final double maxHourValue = 12.0; 

  const WeeklyBarItemWidget({
    super.key,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    // Calcula a altura da barra
    final double barHeight = (value / maxHourValue) * maxBarHeight; 
    
    // Cor da barra: Amarela para Sáb/Dom (fim de semana), Azul para dias úteis
    final bool isWeekend = label == 'Sáb' || label == 'Dom';
    final Color barColor = isWeekend ? Colors.amber : const Color(0xFF3B5998);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // A barra em si
        Container(
          height: maxBarHeight,
          alignment: Alignment.bottomCenter,
          child: Container(
            height: barHeight,
            width: 18,
            decoration: BoxDecoration(
              color: barColor, 
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        const SizedBox(height: 8),
        // Rótulo do dia
        Text(
          label, 
          style: const TextStyle(color: Colors.white70, fontSize: 10)
        ),
      ],
    );
  }
}

// ===========================================
// 3. TELA PRINCIPAL
// ===========================================

class RelatorioSemanalPage extends StatelessWidget {
  const RelatorioSemanalPage({super.key});

  final List<double> horasDormidas = const [6, 5, 7, 8, 5, 9, 7];
  final List<double> qualidadeSono = const [70, 65, 80, 85, 60, 95, 88];
  final List<String> daysLabels = const ["Seg", "Ter", "Qua", "Qui", "Sex", "Sáb", "Dom"];
  final double chartVisualHeight = 120.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0D0A2C),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Relatório Semanal"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Sono", style: TextStyle(fontSize: 26, color: Colors.white)),
            const SizedBox(height: 10),
            
            // --- RESUMO DO SONO (7h 23m / 82) ---
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("7h 23m",
                          style: TextStyle(fontSize: 30, color: Colors.white)),
                      Text("Sono médio", style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: const [
                      Text("82",
                          style: TextStyle(fontSize: 35, color: Colors.white)),
                      Text("Qualidade do sono", style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            
            // --- GRÁFICO PERSONALIZADO (Barras e Linha) ---
            SizedBox(
              height: 200, // Altura total para o gráfico + rótulos
              child: Stack(
                children: [
                    // 1. Eixos Y (Horas e Qualidade)
                    Positioned(
                      left: 0,
                      top: 0,
                      bottom: 25, // Espaço para rótulos X
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text('12h', style: TextStyle(color: Colors.white54, fontSize: 10)),
                          Text('8h', style: TextStyle(color: Colors.white54, fontSize: 10)),
                          Text('4h', style: TextStyle(color: Colors.white54, fontSize: 10)),
                          Text('0h', style: TextStyle(color: Colors.white54, fontSize: 10)),
                        ],
                      ),
                    ),
                    Positioned(
                      right: 0,
                      top: 0,
                      bottom: 25,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text('100', style: TextStyle(color: Colors.white54, fontSize: 10)),
                          Text('80', style: TextStyle(color: Colors.white54, fontSize: 10)),
                          Text('60', style: TextStyle(color: Colors.white54, fontSize: 10)),
                          Text('0', style: TextStyle(color: Colors.white54, fontSize: 10)),
                        ],
                      ),
                    ),

                    // 2. Container Central para os Dados
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 0),
                      child: SizedBox(
                        height: chartVisualHeight,
                        child: Stack(
                          children: [
                            // Linha de Qualidade (Fundo)
                            Positioned.fill(
                              child: CustomPaint(
                                size: Size(double.infinity, chartVisualHeight),
                                painter: WeeklyLinePainter(qualidadeSono, chartVisualHeight),
                              ),
                            ),
                            
                            // Barras de Horas Dormidas (Frente)
                            Positioned.fill(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  for (int i = 0; i < horasDormidas.length; i++)
                                    WeeklyBarItemWidget(
                                      value: horasDormidas[i],
                                      label: daysLabels[i],
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
            // --- FIM DO GRÁFICO ---

            const SizedBox(height: 10),
            const Text(
              "Dormiu melhor no fim de semana.",
              style: TextStyle(color: Colors.white70),
            )
          ],
        ),
      ),
    );
  }
}