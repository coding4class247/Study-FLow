import '/flutter_flow/flutter_flow_util.dart';
import 'meeting_schedule_sheet_widget.dart' show MeetingScheduleSheetWidget;
import 'package:flutter/material.dart';

class MeetingScheduleSheetModel
    extends FlutterFlowModel<MeetingScheduleSheetWidget> {
  ///  Local state fields for this component.

  List<DateTime> localTimes = [];
  void addToLocalTimes(DateTime item) => localTimes.add(item);
  void removeFromLocalTimes(DateTime item) => localTimes.remove(item);
  void removeAtIndexFromLocalTimes(int index) => localTimes.removeAt(index);
  void insertAtIndexInLocalTimes(int index, DateTime item) =>
      localTimes.insert(index, item);
  void updateLocalTimesAtIndex(int index, Function(DateTime) updateFn) =>
      localTimes[index] = updateFn(localTimes[index]);

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
