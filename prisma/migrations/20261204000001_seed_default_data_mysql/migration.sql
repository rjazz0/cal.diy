-- Default data that the upstream PostgreSQL migrations inserted over time,
-- collapsed to its final state (later DELETE/UPDATE statements already applied).

-- Feature flags
INSERT IGNORE INTO `Feature` (`slug`, `enabled`, `description`, `type`) VALUES
  ('emails', false, 'Enable to prevent any emails being send', 'KILL_SWITCH'),
  ('workflows', true, 'Enable workflows for this instance', 'OPERATIONAL'),
  ('teams', true, 'Enable teams for this instance', 'OPERATIONAL'),
  ('webhooks', true, 'Enable webhooks for this instance', 'OPERATIONAL'),
  ('insights', true, 'Enable insights for this instance', 'OPERATIONAL'),
  ('google-workspace-directory', false, 'Enable Google Workspace Directory integration - Syncing of users and groups from Google Workspace to users teams.', 'OPERATIONAL'),
  ('email-verification', true, 'Enable email verification for new users', 'OPERATIONAL'),
  ('organizations', true, 'Manage organizations with multiple teams', 'OPERATIONAL'),
  ('disable-signup', false, 'Enable to prevent users from signing up', 'OPERATIONAL'),
  ('calendar-cache', false, 'Enable Third Party Calendar Cache - Cache third party calendar events to reduce the number of API calls to third party calendar providers.', 'OPERATIONAL'),
  ('attributes', false, 'Enable attributes - Custom fields for users and teams.', 'OPERATIONAL'),
  ('organizer-request-email-v2', false, 'Enable confirmation email with built-in rejection form', 'OPERATIONAL'),
  ('domain-wide-delegation', false, 'Enable Google Workspace Domain-Wide Delegation - Allows system to act on behalf of Google Workspace users.', 'OPERATIONAL'),
  ('calendar-cache-serve', false, 'Whether to serve calendar cache by default or not on a team/user basis.', 'OPERATIONAL'),
  ('salesforce-crm-tasker', false, 'Whether to use tasker for Salesforce CRM event creation or not on a team/user basis.', 'OPERATIONAL'),
  ('delegation-credential', false, 'Enable Delegation Credentials - Allows system to act on behalf of Workspace users on third parties such as google,oulook, etc ...', 'OPERATIONAL'),
  ('cal-video-log-in-overlay', false, 'Enable Log In Overlay - Allows system to show a log in overlay on the Cal Video page.', 'OPERATIONAL'),
  ('workflow-smtp-emails', false, 'Whether to use SMTP for workflow emails or SendGrid on a team/user basis.', 'OPERATIONAL'),
  ('use-api-v2-for-team-slots', false, 'Whether to use API v2 for fetching team schedule slots.', 'OPERATIONAL'),
  ('pbac', true, 'Enables the PBAC feature.', 'OPERATIONAL'),
  ('team-booking-page-cache', false, 'Enable to cache event-type and team data for team booking pages', 'OPERATIONAL'),
  ('cal-ai-voice-agents', false, 'Enable Cal AI Voice Agents - Allow AI-powered voice agents to make phone calls.', 'OPERATIONAL'),
  ('tiered-support-chat', false, 'Enable Tiered Support Chat - Allow users to access different levels of support chat based on their subscription tier.', 'OPERATIONAL'),
  ('calendar-subscription-sync', false, 'Enable calendar subscription synchronization', 'OPERATIONAL'),
  ('calendar-subscription-cache', false, 'Enable calendar subscription cache', 'OPERATIONAL'),
  ('booker-botid', false, 'Enable BotID protection for booking endpoints - Protects booking API endpoints from bot traffic using BotID verification.', 'OPERATIONAL'),
  ('onboarding-v3', true, 'Enable onboarding v3 for all users', 'EXPERIMENT'),
  ('booking-calendar-view', false, 'Enable booking calendar view for all users', 'EXPERIMENT'),
  ('bookings-v3', false, 'Enable bookings redesign v3 for all users', 'EXPERIMENT'),
  ('booking-audit', false, 'Enable booking audit trails - Track all booking actions and changes for organizations', 'OPERATIONAL'),
  ('monthly-proration', false, 'Monthly aggregated seat proration for annual plans', 'RELEASE'),
  ('sidebar-tips', false, 'Enables the tips section in the sidebar.', 'OPERATIONAL'),
  ('hwm-seating', false, 'High water mark seating for monthly billing - charges for peak seats used during billing period', 'RELEASE'),
  ('active-user-billing', false, 'Enable active-user-based billing for teams and organizations', 'OPERATIONAL'),
  ('signup-watchlist-review', false, 'When enabled, new signups are added to the watchlist for review', 'OPERATIONAL'),
  ('sink-shortener', false, 'Enable Sink URL shortener for SMS workflows', 'OPERATIONAL');

INSERT IGNORE INTO `Feature` (`slug`, `enabled`) VALUES ('restriction-schedule', false);

-- Out of office reasons
INSERT IGNORE INTO `OutOfOfficeReason` (`emoji`, `reason`, `enabled`) VALUES
  ('🕒', 'ooo_reasons_unspecified', true),
  ('🏝️', 'ooo_reasons_vacation', true),
  ('🛫', 'ooo_reasons_travel', true),
  ('🤒', 'ooo_reasons_sick_leave', true),
  ('📅', 'ooo_reasons_public_holiday', true);

-- System roles
INSERT IGNORE INTO `Role` (`id`, `name`, `description`, `color`, `type`, `createdAt`, `updatedAt`) VALUES
  ('owner_role', 'Owner', 'Full access to all resources', '#1BA774', 'SYSTEM', NOW(3), NOW(3)),
  ('admin_role', 'Admin', 'Administrative access to most resources', '#6633EE', 'SYSTEM', NOW(3), NOW(3)),
  ('member_role', 'Member', 'Basic member access', '#EAB308', 'SYSTEM', NOW(3), NOW(3));

-- Owner role has wildcard access
INSERT IGNORE INTO `RolePermission` (`id`, `roleId`, `resource`, `action`, `createdAt`) VALUES
  (UUID(), 'owner_role', '*', '*', NOW(3));

INSERT IGNORE INTO `RolePermission` (`id`, `roleId`, `resource`, `action`, `createdAt`)
SELECT UUID(), 'admin_role', p.resource, p.action, NOW(3) FROM (
  SELECT 'eventType' AS resource, 'create' AS action
  UNION ALL SELECT 'eventType', 'read'
  UNION ALL SELECT 'eventType', 'update'
  UNION ALL SELECT 'eventType', 'delete'
  UNION ALL SELECT 'role', 'create'
  UNION ALL SELECT 'role', 'read'
  UNION ALL SELECT 'role', 'update'
  UNION ALL SELECT 'role', 'delete'
  UNION ALL SELECT 'team', 'create'
  UNION ALL SELECT 'team', 'read'
  UNION ALL SELECT 'team', 'update'
  UNION ALL SELECT 'team', 'invite'
  UNION ALL SELECT 'team', 'remove'
  UNION ALL SELECT 'team', 'changeMemberRole'
  UNION ALL SELECT 'team', 'listMembers'
  UNION ALL SELECT 'team', 'impersonate'
  UNION ALL SELECT 'team', 'manageBilling'
  UNION ALL SELECT 'team', 'listMembersPrivate'
  UNION ALL SELECT 'organization', 'read'
  UNION ALL SELECT 'organization', 'update'
  UNION ALL SELECT 'organization', 'listMembers'
  UNION ALL SELECT 'organization', 'invite'
  UNION ALL SELECT 'organization', 'remove'
  UNION ALL SELECT 'organization', 'manageBilling'
  UNION ALL SELECT 'organization', 'changeMemberRole'
  UNION ALL SELECT 'organization', 'impersonate'
  UNION ALL SELECT 'organization', 'listMembersPrivate'
  UNION ALL SELECT 'organization', 'passwordReset'
  UNION ALL SELECT 'organization.attributes', 'create'
  UNION ALL SELECT 'organization.attributes', 'read'
  UNION ALL SELECT 'organization.attributes', 'update'
  UNION ALL SELECT 'organization.attributes', 'delete'
  UNION ALL SELECT 'organization.attributes', 'editUsers'
  UNION ALL SELECT 'booking', 'read'
  UNION ALL SELECT 'booking', 'update'
  UNION ALL SELECT 'booking', 'readTeamBookings'
  UNION ALL SELECT 'booking', 'readOrgBookings'
  UNION ALL SELECT 'booking', 'readRecordings'
  UNION ALL SELECT 'booking', 'readTeamAuditLogs'
  UNION ALL SELECT 'booking', 'readOrgAuditLogs'
  UNION ALL SELECT 'insights', 'read'
  UNION ALL SELECT 'availability', 'create'
  UNION ALL SELECT 'availability', 'read'
  UNION ALL SELECT 'availability', 'update'
  UNION ALL SELECT 'availability', 'delete'
  UNION ALL SELECT 'availability', 'override'
  UNION ALL SELECT 'ooo', 'create'
  UNION ALL SELECT 'ooo', 'read'
  UNION ALL SELECT 'ooo', 'update'
  UNION ALL SELECT 'ooo', 'delete'
  UNION ALL SELECT 'workflow', 'create'
  UNION ALL SELECT 'workflow', 'read'
  UNION ALL SELECT 'workflow', 'update'
  UNION ALL SELECT 'workflow', 'delete'
  UNION ALL SELECT 'routingForm', 'create'
  UNION ALL SELECT 'routingForm', 'read'
  UNION ALL SELECT 'routingForm', 'update'
  UNION ALL SELECT 'routingForm', 'delete'
  UNION ALL SELECT 'routingForm', 'manage'
  UNION ALL SELECT 'apiKey', 'create'
  UNION ALL SELECT 'apiKey', 'read'
  UNION ALL SELECT 'apiKey', 'delete'
  UNION ALL SELECT 'apiKey', 'findKeyOfType'
  UNION ALL SELECT 'webhook', 'create'
  UNION ALL SELECT 'webhook', 'read'
  UNION ALL SELECT 'webhook', 'update'
  UNION ALL SELECT 'webhook', 'delete'
  UNION ALL SELECT 'watchlist', 'create'
  UNION ALL SELECT 'watchlist', 'read'
  UNION ALL SELECT 'watchlist', 'update'
  UNION ALL SELECT 'watchlist', 'delete'
  UNION ALL SELECT 'featureOptIn', 'read'
  UNION ALL SELECT 'featureOptIn', 'update'
) AS p;

INSERT IGNORE INTO `RolePermission` (`id`, `roleId`, `resource`, `action`, `createdAt`)
SELECT UUID(), 'member_role', p.resource, p.action, NOW(3) FROM (
  SELECT 'eventType' AS resource, 'read' AS action
  UNION ALL SELECT 'team', 'read'
  UNION ALL SELECT 'team', 'listMembers'
  UNION ALL SELECT 'role', 'read'
  UNION ALL SELECT 'organization', 'read'
  UNION ALL SELECT 'organization', 'listMembers'
  UNION ALL SELECT 'organization.attributes', 'read'
  UNION ALL SELECT 'booking', 'update'
  UNION ALL SELECT 'availability', 'read'
  UNION ALL SELECT 'availability', 'update'
  UNION ALL SELECT 'ooo', 'read'
  UNION ALL SELECT 'workflow', 'read'
  UNION ALL SELECT 'routingForm', 'read'
  UNION ALL SELECT 'webhook', 'read'
  UNION ALL SELECT 'featureOptIn', 'read'
) AS p;

-- Actor used for system-initiated booking actions
INSERT IGNORE INTO `AuditActor` (`id`, `type`, `name`, `createdAt`) VALUES
  ('00000000-0000-0000-0000-000000000000', 'system', 'System', NOW(3));
