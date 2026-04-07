import 'package:flutter/material.dart';
import 'package:saas/models/tanent_model.dart';

class TenantViewModel extends ChangeNotifier {
  TenantModel tenant = TenantModel(
    name: "Trackforce Enterprise",
    id: "TRN-7742-XP91",
    plan: "Enterprise Nexus",
    billing: "Annual",
    renewalDate: "Dec 20, 2026",
    managed: 450,
    limit: 500,
    available: 50,
  );
}