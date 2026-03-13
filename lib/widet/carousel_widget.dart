import 'package:flutter/material.dart';
import 'package:instagram_clone/widet/pinch_zoom_image.dart';


class CarouselWidget extends StatefulWidget {

  final List<String> images;

  const CarouselWidget({super.key, required this.images});

  @override
  State<CarouselWidget> createState() => _CarouselWidgetState();
}

class _CarouselWidgetState extends State<CarouselWidget> {

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [

        SizedBox(
          height: 350,

          child: PageView.builder(
            itemCount: widget.images.length,

            onPageChanged: (index){
              setState(() {
                currentIndex = index;
              });
            },

            itemBuilder: (context,index){

              return PinchZoomImage(
                imageUrl: widget.images[index],
              );
            },
          ),
        ),

        const SizedBox(height: 8),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.images.length, (index){
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: currentIndex == index
                    ? Colors.blue
                    : Colors.grey,
              ),
            );
          }),
        )
      ],
    );
  }
}