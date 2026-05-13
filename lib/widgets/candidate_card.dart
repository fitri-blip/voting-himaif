import 'package:flutter/material.dart';

class CandidateCard extends StatelessWidget {
  final dynamic candidate;
  final bool showVoteCount;
  final bool isSelected;
  final VoidCallback? onTap;

  const CandidateCard({
    super.key,
    required this.candidate,
    this.showVoteCount = true,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: isSelected ? 6 : 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: isSelected ? const BorderSide(color: Colors.blue, width: 3) : BorderSide.none,
        ),
        margin: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16)),
              child: candidate.localImage != null && candidate.localImage.toString().isNotEmpty
                  ? Image.asset(
                      candidate.localImage,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(height: 180, color: Colors.blue.shade100, child: Center(child: Icon(Icons.person, size: 80, color: Colors.blue.shade700)));
                      },
                    )
                  : Container(height: 180, color: Colors.blue.shade100, child: Center(child: Icon(Icons.person, size: 80, color: Colors.blue.shade700))),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(child: Text(candidate.name ?? '', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
                  if (showVoteCount)
                    Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(20)), child: Text('${candidate.voteCount ?? 0} suara', style: TextStyle(color: Colors.blue.shade700, fontWeight: FontWeight.bold, fontSize: 12))),
                ]),
                if (candidate.vision != null && candidate.vision.toString().isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(candidate.vision, style: const TextStyle(fontSize: 11, color: Color(0xFF1A237E), fontStyle: FontStyle.italic), maxLines: 2, overflow: TextOverflow.ellipsis),
                ],
                if (candidate.description != null && candidate.description.toString().isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(candidate.description, style: TextStyle(color: Colors.grey.shade700, height: 1.5)),
                ],
              ]),
            ),
          ],
        ),
      ),
    );
  }
}