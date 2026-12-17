borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(isCurrent ? Icons.equalizer : Icons.music_note, color: Colors.white),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(song.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.bold, color: isCurrent ? const Color(0xFF7B61FF) : Colors.white)),
                                      Text(song.artist ?? 'Unknown', maxLines: 1, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                    ],
                                  ),
                                ),
                                Icon(Icons.play_circle_fill, color: isCurrent ? const Color(0xFF7B61FF) : Colors.grey),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }
}
