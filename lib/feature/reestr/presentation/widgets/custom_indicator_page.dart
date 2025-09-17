import 'package:flutter/material.dart';

class CustomIndicatorPage extends StatefulWidget {
  const CustomIndicatorPage({super.key});

  @override
  State<CustomIndicatorPage> createState() => _CustomIndicatorPageState();
}

class _CustomIndicatorPageState extends State<CustomIndicatorPage> {
  final PageController _controller = PageController();
  int _currentIndex = 0;
  final colors = [Colors.red, Colors.green, Colors.blue];

  void _onTapIndicator(int index) {
    _controller.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _onTapNextPage() {
    _controller.animateToPage(
      _currentIndex + 1,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _onTapPrevPage() {
    _controller.animateToPage(
      _currentIndex - 1,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Custom Dot Indicator')),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: colors.length,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              itemBuilder:
                  (context, index) => GestureDetector(
                    onTap: () {
                      setState(() {
                        if (_currentIndex < 2) {
                          _onTapNextPage();
                        } else if (_currentIndex > 0) {
                          _onTapPrevPage();
                        }
                      });
                    },
                    child: Container(
                      color: colors[index],
                      child: Center(
                        child: Text(
                          'Page ${index + 1}',
                          style: TextStyle(fontSize: 32, color: Colors.white),
                        ),
                      ),
                    ),
                  ),
            ),
          ),

          // Кастомный "dot" индикатор
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(colors.length, (index) {
                final isActive = index == _currentIndex;

                return GestureDetector(
                  onTap: () => _onTapIndicator(index),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    margin: EdgeInsets.symmetric(horizontal: 6),
                    width: isActive ? 24 : 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: isActive ? Colors.black : Colors.grey,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
