import 'package:flutter/material.dart';

class PaginationWidget extends StatefulWidget {
  @override
  _PaginationWidgetState createState() => _PaginationWidgetState();
}

class _PaginationWidgetState extends State<PaginationWidget> {
  int currentPage = 1;
  final int totalPages = 29;

  List<int> get visiblePages {
    if (totalPages <= 5) {
      return List.generate(totalPages, (index) => index + 1);
    } else if (currentPage <= 3) {
      return [1, 2, 3, 4, -1, totalPages]; // -1 = '...'
    } else if (currentPage >= totalPages - 2) {
      return [
        1,
        -1,
        totalPages - 3,
        totalPages - 2,
        totalPages - 1,
        totalPages,
      ];
    } else {
      return [
        1,
        -1,
        currentPage - 1,
        currentPage,
        currentPage + 1,
        -1,
        totalPages,
      ];
    }
  }

  void goToPage(int page) {
    if (page >= 1 && page <= totalPages) {
      setState(() {
        currentPage = page;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: [
        // Prev
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade300),
          ),
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: GestureDetector(
            onTap: currentPage > 1 ? () => goToPage(currentPage - 1) : null,
            child: Icon(Icons.chevron_left),
          ),
        ),

        // Page buttons
        ...visiblePages.map((page) {
          if (page == -1) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300),
              ),
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Column(
                children: [
                  Text('...', style: TextStyle(),textAlign: TextAlign.center,),
                ],
              ),
            );
          } else {
            final isActive = page == currentPage;
            return GestureDetector(
              onTap: () => goToPage(page),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: isActive ? Colors.green : Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Text(
                  '$page',
                  style: TextStyle(
                    color: isActive ? Colors.white : Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          }
        }).toList(),

        // Next
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade300),
          ),
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: GestureDetector(
            onTap:
                currentPage < totalPages
                    ? () => goToPage(currentPage + 1)
                    : null,
            child: Icon(Icons.chevron_right),
          ),
        ),
        // IconButton(
        //   onPressed:
        //       currentPage < totalPages ? () => goToPage(currentPage + 1) : null,
        //   icon: Icon(Icons.chevron_right),
        // ),
      ],
    );
  }
}
