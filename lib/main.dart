import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Course Cards UI',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Course Cards"),
          backgroundColor: Colors.deepPurple,
        ),
        body: const Padding(
          padding: EdgeInsets.all(12.0),
          child: CourseGrid(),
        ),
      ),
    );
  }
}

class CourseGrid extends StatelessWidget {
  const CourseGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2, // 2 cards in a row
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 0.72, // control height ratio
      children: const [
        CourseCard(
          imageUrl: "assets/images/1.PNG",
          title: "Full Stack Web Development with JavaScript (MERN)",
          batch: "ব্যাচ ১৯",
          duration: "৬ মাসের ব্যাচ",
          time: "৬০ দিন বাকি",
        ),
        CourseCard(
          imageUrl: "assets/images/2.PNG",
          title: "Full Stack Web Development with Python, Django & React",
          batch: "ব্যাচ ০৬",
          duration: "৬ মাসের ব্যাচ",
          time: "৪০ দিন বাকি",
        ),
        CourseCard(
          imageUrl: "assets/images/3.PNG",
          title: "Full Stack Web Development with ASP.Net Core",
          batch: "ব্যাচ ০৪",
          duration: "৬ মাসের ব্যাচ",
          time: "৩৬ দিন বাকি",
        ),
        CourseCard(
          imageUrl: "assets/images/4.PNG",
          title: "SQA: Manual & Automated Testing",

          batch: "ব্যাচ ১০",
          duration: "৬ মাসের ব্যাচ",
          time: "৪৮ দিন বাকি",
        ),
      ],
    );
  }
}

class CourseCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String batch;
  final String duration;
  final String time;

  const CourseCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.batch,
    required this.duration,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Course Image
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: Image.network(
              imageUrl,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          // Info Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildTag(batch),
                _buildTag(duration),
                _buildTag(time),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Spacer(),
          // Button
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey.shade100,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              onPressed: () {},
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("বিস্তারিত দেখুন"),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward, size: 16),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
      ),
    );
  }
}

