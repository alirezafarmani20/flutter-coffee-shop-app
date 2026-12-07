import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';

/// Lets the user choose a saved location or use the device location.
class SetLocation extends StatefulWidget {
  const SetLocation({
    super.key,
    this.initialLocation = 'Bilzen, Tanjungbalai',
    this.onLocationChanged,
  });

  final String initialLocation;
  final ValueChanged<String>? onLocationChanged;

  @override
  State<SetLocation> createState() => _SetLocationState();
}

class _SetLocationState extends State<SetLocation> {
  late String _location;
  bool _isLoading = false;

  static const List<String> _locations = [
    'Bilzen, Tanjungbalai',
    'Tehran, Iran',
    'London, United Kingdom',
    'Paris, France',
  ];

  @override
  void initState() {
    super.initState();
    _location = widget.initialLocation;
  }

  /// Updates the displayed value and notifies the parent widget.
  void _selectLocation(String location) {
    setState(() => _location = location);
    widget.onLocationChanged?.call(location);
  }

  /// Reads the device position and converts it to a city and country.
  Future<void> _useCurrentLocation() async {
    setState(() => _isLoading = true);

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('Location services are disabled');
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        throw Exception('Location permission was denied');
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      final placemarks = await Geocoding().placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      final place = placemarks.isNotEmpty ? placemarks.first : null;
      final city = place?.locality?.trim();
      final country = place?.country?.trim();
      final location = [
        if (city != null && city.isNotEmpty) city,
        if (country != null && country.isNotEmpty) country,
      ].join(', ');

      if (location.isNotEmpty) {
        _selectLocation(location);
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(error.toString().replaceFirst('Exception: ', '')),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  /// Opens the saved locations and current-location options.
  Future<void> _openLocationPicker() async {
    await showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Text(
                  'Select location',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ),
              for (final location in _locations)
                ListTile(
                  leading: const Icon(Icons.location_on_outlined),
                  title: Text(location),
                  trailing: _location == location
                      ? const Icon(Icons.check, color: Color(0xffC67C4E))
                      : null,
                  onTap: () {
                    _selectLocation(location);
                    Navigator.pop(sheetContext);
                  },
                ),
              ListTile(
                leading: _isLoading
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.my_location),
                title: const Text('Use my current location'),
                onTap: _isLoading
                    ? null
                    : () {
                        Navigator.pop(sheetContext);
                        _useCurrentLocation();
                      },
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _openLocationPicker,
      borderRadius: BorderRadius.circular(8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              _location,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xffFFFFFF),
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.keyboard_arrow_down,
            color: Color(0xffFFFFFF),
            size: 20,
          ),
        ],
      ),
    );
  }
}
