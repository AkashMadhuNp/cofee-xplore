import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HeaderContainer extends StatelessWidget {
  final String userName;
  final VoidCallback? onProfileTap;
  final VoidCallback? onMenuTap;
  final VoidCallback? onFilterTap;
  final TextEditingController? searchController;
  final ValueChanged<String>? onSearchChanged;

  const HeaderContainer({
    super.key,
    required this.userName,
    this.onProfileTap,
    this.onMenuTap,
    this.onFilterTap,
    this.searchController,
    this.onSearchChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.05,
        vertical: 20,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome Text
          _buildWelcomeText(theme),
          const SizedBox(height: 16),
          
          // Name and Icons Row
          _buildNameAndIconsRow(theme),
          const SizedBox(height: 20),
          
          // Search Field and Filter Row
          _buildSearchAndFilterRow(theme),
        ],
      ),
    );
  }

  Widget _buildWelcomeText(ThemeData theme) {
    return Text(
      'Welcome',
      style: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: theme.colorScheme.surface.withOpacity(0.8),
        letterSpacing: 0.3,
      ),
    );
  }

  Widget _buildNameAndIconsRow(ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Name Text (Left side)
        Expanded(
          child: Text(
            userName,
            style: GoogleFonts.inter(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.surface,
              letterSpacing: -0.5,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        
        // Icons (Right side)
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Profile Icon
            Container(
              height: 44,
              width: 44,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface.withOpacity(0.15),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: theme.colorScheme.surface.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: IconButton(
                onPressed: onProfileTap,
                icon: Icon(
                  Icons.person_outline,
                  color: theme.colorScheme.surface,
                  size: 22,
                ),
                splashRadius: 22,
                padding: EdgeInsets.zero,
              ),
            ),
            
            // Menu Icon
            Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                color: theme.colorScheme.surface.withOpacity(0.15),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: theme.colorScheme.surface.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: IconButton(
                onPressed: onMenuTap,
                icon: Icon(
                  Icons.menu,
                  color: theme.colorScheme.surface,
                  size: 22,
                ),
                splashRadius: 22,
                padding: EdgeInsets.zero,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSearchAndFilterRow(ThemeData theme) {
    return Row(
      children: [
        // Search Field (Expanded to take most space)
        Expanded(
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: theme.colorScheme.surface.withOpacity(0.15),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: theme.colorScheme.surface.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: TextField(
              controller: searchController,
              onChanged: onSearchChanged,
              style: GoogleFonts.inter(
                color: theme.colorScheme.surface,
                fontSize: 16,
              ),
              decoration: InputDecoration(
                hintText: 'Search coffee, shops, reviews...',
                hintStyle: GoogleFonts.inter(
                  color: theme.colorScheme.surface.withOpacity(0.6),
                  fontSize: 14,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: theme.colorScheme.surface.withOpacity(0.7),
                  size: 22,
                ),
                suffixIcon: searchController?.text.isNotEmpty == true
                    ? IconButton(
                        onPressed: () {
                          searchController?.clear();
                          onSearchChanged?.call('');
                        },
                        icon: Icon(
                          Icons.clear,
                          color: theme.colorScheme.surface.withOpacity(0.7),
                          size: 20,
                        ),
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
              ),
            ),
          ),
        ),
        
        const SizedBox(width: 12),
        
        // Filter Icon Button
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            color: theme.colorScheme.surface.withOpacity(0.15),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(
              color: theme.colorScheme.surface.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: IconButton(
            onPressed: onFilterTap,
            icon: Icon(
              Icons.filter_list,
              color: theme.colorScheme.surface,
              size: 22,
            ),
            splashRadius: 25,
            padding: EdgeInsets.zero,
          ),
        ),
      ],
    );
  }
}

