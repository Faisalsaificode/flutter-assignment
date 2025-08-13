import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../bloc/images_bloc.dart';
import '../widgets/image_list_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<ImagesBloc>().add(ImagesFetchRequested(limit: 10));
  }

  @override
  Widget build(BuildContext context) {
    final titleStyle = GoogleFonts.montserrat(
      fontWeight: FontWeight.w600,
      fontSize: 16,
      color: Colors.black87,
    );
    final descStyle = GoogleFonts.montserrat(
      fontWeight: FontWeight.w400,
      fontSize: 13,
      color: Colors.grey.shade800,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Picsum Images')),
      body: BlocBuilder<ImagesBloc, ImagesState>(
        builder: (context, state) {
          if (state is ImagesLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ImagesLoaded) {
            final items = state.items;
            return ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 12),
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return ImageListItem(
                  image: item,
                  titleStyle: titleStyle,
                  descStyle: descStyle,
                );
              },
            );
          } else if (state is ImagesError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
