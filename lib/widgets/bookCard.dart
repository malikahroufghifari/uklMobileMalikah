import 'package:flutter/material.dart';
import '../models/modelBuku.dart';

class BookCard extends StatelessWidget {
  final BookModel book;
  final double width;
  final bool compact;
  final bool showRating;
  final bool showCategory;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const BookCard({
    super.key,
    required this.book,
    this.width = 160,
    this.compact = false,
    this.showRating = false,
    this.showCategory = false,
    this.onTap,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      splashColor: Colors.deepPurple.withOpacity(0.1),
      child: Container(
        width: width,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 6,
              offset: const Offset(1, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPoster(),
            const SizedBox(height: 8),
            _buildTitle(),
            const SizedBox(height: 4),
            _buildAuthor(),
            const SizedBox(height: 4),
            _buildStatusAndRating(),
            if (showCategory) ...[const SizedBox(height: 6), _buildCategory()],
            if (onEdit != null || onDelete != null) ...[
              const SizedBox(height: 10),
              _buildActionButtons(),
            ],
          ],
        ),
      ),
    );
  }

  // ============================
  //  Sub-Widget: Poster
  // ============================
  Widget _buildPoster() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(
        book.poster,
        height: compact ? 110 : 180,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, _, __) => Container(
          height: compact ? 110 : 180,
          width: double.infinity,
          color: Colors.grey.shade200,
          child: const Icon(Icons.broken_image, size: 40, color: Colors.grey),
        ),
      ),
    );
  }

  // ============================
  //  Sub-Widget: Title
  // ============================
  Widget _buildTitle() {
    return Text(
      book.judul,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
    );
  }

  // ============================
  //  Sub-Widget: Author
  // ============================
  Widget _buildAuthor() {
    return Text(
      "Penulis: ${book.penulis}",
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(fontSize: 12, color: Colors.black87),
    );
  }

  // ============================
  //  Sub-Widget: Status + Rating
  // ============================
  Widget _buildStatusAndRating() {
    return Row(
      children: [
        Chip(
          label: Text(book.status, style: const TextStyle(fontSize: 10)),
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.zero,
        ),

        if (showRating) ...[
          const SizedBox(width: 6),
          Row(
            children: List.generate(5, (index) {
              final star = index + 1;
              return Icon(
                book.rating >= star
                    ? Icons.star
                    : (book.rating >= star - 0.5
                          ? Icons.star_half
                          : Icons.star_border),
                size: 14,
                color: const Color(0xFFBDA6F7),
              );
            }),
          ),
        ],
      ],
    );
  }

  // ============================
  //  Sub-Widget: Category
  // ============================
  Widget _buildCategory() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.deepPurple.shade50,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        book.kategori,
        style: const TextStyle(
          fontSize: 11,
          color: Colors.deepPurple,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ============================
  //  Sub-Widget: Buttons
  // ============================
  Widget _buildActionButtons() {
    return Row(
      children: [
        if (onEdit != null)
          Expanded(
            child: _actionButton(
              label: "Edit",
              color: Colors.deepPurpleAccent,
              textColor: Colors.white,
              onTap: onEdit!,
            ),
          ),
        if (onDelete != null) ...[
          const SizedBox(width: 8),
          Expanded(
            child: _actionButton(
              label: "Hapus",
              color: Colors.deepPurple.shade200,
              textColor: Colors.deepPurple,
              onTap: onDelete!,
            ),
          ),
        ],
      ],
    );
  }

  Widget _actionButton({
    required String label,
    required Color color,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(6),
        ),
        alignment: Alignment.center,
        child: Text(label, style: TextStyle(color: textColor, fontSize: 13)),
      ),
    );
  }
}
