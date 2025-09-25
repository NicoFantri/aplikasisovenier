import 'package:flutter/material.dart';
import '../appcolor/app_colors.dart';
import 'dart:async';

class TrackOrderView extends StatefulWidget {
  final String? orderId;

  const TrackOrderView({Key? key, this.orderId}) : super(key: key);

  @override
  State<TrackOrderView> createState() => _TrackOrderViewState();
}

class _TrackOrderViewState extends State<TrackOrderView> {
  bool _showOrderStatus = true;
  List<OrderStatusItem> _orderStatuses = [];

  @override
  void initState() {
    super.initState();

    // In a real app, you would fetch order status from API
    _orderStatuses = [
      OrderStatusItem(
        status: 'Packing',
        location: 'Kuta utara',
        completed: true,
        timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      ),
      OrderStatusItem(
        status: 'Picked',
        location: 'Kuta selatan',
        completed: true,
        timestamp: DateTime.now().subtract(const Duration(hours: 4)),
      ),
      OrderStatusItem(
        status: 'In Transit',
        location: 'Badung',
        completed: true,
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      OrderStatusItem(
        status: 'Delivered',
        location: 'Surabaya',
        completed: false,
        timestamp: null,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            _buildMapView(),
            _buildAppBar(),
            if (_showOrderStatus) _buildOrderStatusPanel(),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        child: Row(
          children: [
            IconButton(
              icon: Icon(
                Icons.arrow_back_ios_rounded,
                color: AppColors.textPrimary,
                size: 20,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            const Expanded(
              child: Center(
                child: Text(
                  'Track order',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            IconButton(
              icon: Icon(
                Icons.notifications_none_rounded,
                color: AppColors.textPrimary,
                size: 24,
              ),
              onPressed: () {
                // Handle notification tap
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMapView() {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        children: [
          // Map placeholder - in a real app, use Google Maps or Mapbox
          Image.network(
            '/api/placeholder/400/750',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
            color: const Color(0xFFEEEEEE), // Light gray for map background
            colorBlendMode: BlendMode.darken,
          ),

          // Delivery route line
          CustomPaint(
            size: Size(MediaQuery.of(context).size.width, MediaQuery.of(context).size.height),
            painter: RouteLinePainter(),
          ),

          // Destination marker
          Positioned(
            top: 120,
            right: 100,
            child: _buildMapMarker(isDestination: true),
          ),

          // Current location marker
          Positioned(
            bottom: 200,
            left: 80,
            child: _buildMapMarker(isDestination: false),
          ),
        ],
      ),
    );
  }

  Widget _buildMapMarker({required bool isDestination}) {
    return Container(
      decoration: BoxDecoration(
        color: isDestination ? AppColors.primary : Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          )
        ],
      ),
      padding: const EdgeInsets.all(8),
      child: Icon(
        isDestination ? Icons.place : Icons.directions_bus_filled_rounded,
        color: isDestination ? Colors.white : AppColors.primary,
        size: 20,
      ),
    );
  }

  Widget _buildOrderStatusPanel() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Panel header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Order Status',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: () {
                      setState(() {
                        _showOrderStatus = false;
                      });

                      // Show a button to restore the panel
                      Timer(const Duration(seconds: 1), () {
                        if (!_showOrderStatus && mounted) {
                          _showRestoreButton();
                        }
                      });
                    },
                  ),
                ],
              ),
            ),

            // Order status timeline
            _buildOrderStatusTimeline(),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderStatusTimeline() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      child: Column(
        children: List.generate(_orderStatuses.length, (index) {
          final status = _orderStatuses[index];
          final isLast = index == _orderStatuses.length - 1;

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Status indicator and line
              SizedBox(
                width: 24,
                child: Column(
                  children: [
                    // Circle indicator
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: status.completed ? AppColors.primary : Colors.white,
                        border: Border.all(
                          color: status.completed ? AppColors.primary : AppColors.textSecondary.withOpacity(0.5),
                          width: 2,
                        ),
                      ),
                    ),
                    // Vertical line
                    if (!isLast)
                      Container(
                        width: 2,
                        height: 50,
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        color: status.completed
                            ? AppColors.primary
                            : AppColors.textSecondary.withOpacity(0.2),
                      ),
                  ],
                ),
              ),

              const SizedBox(width: 16),

              // Status details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      status.status,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: status.completed
                            ? AppColors.primary
                            : AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      status.location,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    if (!isLast) const SizedBox(height: 32),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  void _showRestoreButton() {
    setState(() {
      // Show a fab-like button to restore the status panel
      OverlayEntry entry = OverlayEntry(
        builder: (context) => Positioned(
          bottom: 20,
          right: 20,
          child: FloatingActionButton(
            onPressed: () {
              setState(() {
                _showOrderStatus = true;
              });
              // Remove the overlay
            },
            backgroundColor: AppColors.primary,
            child: const Icon(Icons.receipt_long, color: Colors.white),
          ),
        ),
      );

      // Add to overlay
      Overlay.of(context).insert(entry);
    });
  }
}

// Custom painter for drawing the route line
class RouteLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Create a route path - customize as needed
    final path = Path();
    path.moveTo(size.width * 0.2, size.height * 0.65); // Start point
    path.quadraticBezierTo(
        size.width * 0.5, size.height * 0.45,
        size.width * 0.3, size.height * 0.3
    );
    path.quadraticBezierTo(
        size.width * 0.2, size.height * 0.2,
        size.width * 0.7, size.height * 0.2
    );

    // Draw the path
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Model class for order status items
class OrderStatusItem {
  final String status;
  final String location;
  final bool completed;
  final DateTime? timestamp;

  OrderStatusItem({
    required this.status,
    required this.location,
    required this.completed,
    this.timestamp,
  });
}