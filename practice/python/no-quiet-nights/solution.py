from collections import OrderedDict
def group_by_hour(events):
  event_agg = OrderedDict()
  for event in events:
    event_agg.setdefault(event['ts'][:13], [])\
             .append(event['type'])
  return event_agg
