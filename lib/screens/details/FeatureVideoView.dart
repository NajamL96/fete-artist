import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:video_player/video_player.dart';

class FeaturedVideoView extends StatefulWidget {
  const FeaturedVideoView({Key? key, this.videoUrl}) : super(key: key);
  final videoUrl;

  @override
  State<FeaturedVideoView> createState() => _FeaturedVideoViewState();
}

class _FeaturedVideoViewState extends State<FeaturedVideoView> {
  late VideoPlayerController _videoPlayerController;
  late Future _initializeVideoPlayer;
  bool _isVideoPlaying = true;

  @override
  void initState() {
    _videoPlayerController = VideoPlayerController.network(widget.videoUrl);
    _initializeVideoPlayer = _videoPlayerController.initialize();
    _videoPlayerController.play();
    _videoPlayerController.setLooping(true);
    super.initState();
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    super.dispose();
  }

  void _pausePlayVideo() {
    _isVideoPlaying
        ? _videoPlayerController.pause()
        : _videoPlayerController.play();
    setState(() {
      _isVideoPlaying = !_isVideoPlaying;
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back_ios,
            color: Colors.white,
          ),
        ),
      ),
      body: Container(
        color: Colors.black,
        height: height,
        width: width,
        child: FutureBuilder(
            future: _initializeVideoPlayer,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                return GestureDetector(
                  onTap: () {
                    _pausePlayVideo();
                  },
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      VideoPlayer(_videoPlayerController),
                      IconButton(
                          onPressed: () {
                            _pausePlayVideo();
                          },
                          icon: Icon(
                            Icons.play_arrow,
                            color: Colors.white
                                .withOpacity(_isVideoPlaying ? 0 : 0.5),
                            size: 60,
                          ))
                    ],
                  ),
                );
              } else {
                return Container(
                  alignment: Alignment.center,
                  child: Lottie.asset('Assets/images/Loading.json',
                      width: 100, height: 100, fit: BoxFit.cover),
                );
              }
            }),
      ),
    );
  }
}
