import 'package:flutter/cupertino.dart';


import '../home_screen.dart';
import 'build_post_card.dart';

class BuildSocialPosts  extends StatefulWidget{
  const BuildSocialPosts({super.key});

  @override
  State<BuildSocialPosts> createState() => _BuildSocialPostsState();
}

class _BuildSocialPostsState extends State<BuildSocialPosts> {

  final List<PostData> posts = [
    PostData(
      userName: 'Ahmed Khan',
      userImage: 'A',
      userTrade: 'Mechanical Engineer',
      timeAgo: '2 hours ago',
      content:
      'Just got my visa approved for Saudi Arabia! Excited to start my new journey. Thanks to Gulf Connect for the support! 🇸🇦✈️',
      image: 'https://picsum.photos/400/200?random=1',
      likes: 45,
      comments: 12,
      shares: 8,
      isLiked: false,
    ),
    PostData(
      userName: 'Priya Sharma',
      userImage: 'P',
      userTrade: 'Software Developer',
      timeAgo: '4 hours ago',
      content:
      'Looking for job opportunities in Dubai. I have 5+ years of experience in full-stack development. Any leads would be appreciated! 🚀',
      image: null,
      likes: 23,
      comments: 15,
      shares: 5,
      isLiked: true,
    ),
    PostData(
      userName: 'Mohammed Ali',
      userImage: 'M',
      userTrade: 'Project Manager',
      timeAgo: '1 day ago',
      content:
      'Sharing my experience with the visa process for Qatar. It was smooth and well-guided. Feel free to ask any questions! 🇶🇦 #QatarVisa',
      image: 'https://picsum.photos/400/200?random=2',
      likes: 67,
      comments: 28,
      shares: 15,
      isLiked: false,
    ),
    PostData(
      userName: 'Sneha Patel',
      userImage: 'S',
      userTrade: 'Registered Nurse',
      timeAgo: '2 days ago',
      content:
      'I am looking for nurses for a hospital in Abu Dhabi. 3+ years experience required. Great salary and benefits! DM me for details. 🏥',
      image: null,
      likes: 34,
      comments: 19,
      shares: 42,
      isLiked: false,
    ),
  ];


  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return BuildPostCard(post: post);
      },
    );
  }
}