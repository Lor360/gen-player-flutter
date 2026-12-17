),
                      GestureDetector(onTap: next, child: neu(r: 100, child: const Icon(Icons.skip_next))),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Align(alignment: Alignment.centerLeft, child: Text('Your Songs', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)))),
          const SizedBox(height: 10),
          Expanded(
            child: songs.isEmpty
                ? const Center(child: Text('No songs found. Allow permission.'))
                : ListView.builder(
                    itemCount: songs.length,
                    itemBuilder: (context, i) {
                      final s = songs[i];
                      final isCur = i == cur;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                        child: GestureDetector(
                          onTap: () => play(i),
                          child: neu(
                            r: 18,
                            p: 12,
                            child: Row(
                              children: [
                                Container(height: 50, width: 50, decoration: BoxDecoration(color: isCur ? const Color(0xFF7B61FF) : const Color(0xFF2A2A35), borderRadius: BorderRadius.circular(12)), child: Icon(isCur ? Icons.equalizer : Icons.music_note, color: Colors.white)),
                                const SizedBox(width: 12),
                                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(s.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.bold, color: isCur ? const Color(0xFF7B61FF) : Colors.white)), Text(s.artist ?? 'Unknown', style: const TextStyle(color: Colors.grey, fontSize: 12))])),
                                Icon(Icons.play_circle_fill, color: isCur ? const Color(0xFF7B61FF) : Colors.grey),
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
  void dispose() { player.dispose(); super.dispose(); }
}
