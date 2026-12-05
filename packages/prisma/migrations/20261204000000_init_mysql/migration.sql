-- CreateTable
CREATE TABLE `Host` (
    `userId` INTEGER NOT NULL,
    `eventTypeId` INTEGER NOT NULL,
    `isFixed` BOOLEAN NOT NULL DEFAULT false,
    `priority` INTEGER NULL,
    `weight` INTEGER NULL,
    `weightAdjustment` INTEGER NULL,
    `scheduleId` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `groupId` VARCHAR(191) NULL,
    `memberId` INTEGER NULL,

    INDEX `Host_memberId_idx`(`memberId`),
    INDEX `Host_userId_idx`(`userId`),
    INDEX `Host_eventTypeId_idx`(`eventTypeId`),
    INDEX `Host_scheduleId_idx`(`scheduleId`),
    PRIMARY KEY (`userId`, `eventTypeId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `HostGroup` (
    `id` VARCHAR(191) NOT NULL,
    `name` VARCHAR(191) NOT NULL,
    `eventTypeId` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `HostGroup_name_idx`(`name`),
    INDEX `HostGroup_eventTypeId_idx`(`eventTypeId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `HostLocation` (
    `id` VARCHAR(191) NOT NULL,
    `userId` INTEGER NOT NULL,
    `eventTypeId` INTEGER NOT NULL,
    `type` TEXT NOT NULL,
    `credentialId` INTEGER NULL,
    `link` TEXT NULL,
    `address` TEXT NULL,
    `phoneNumber` TEXT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `HostLocation_credentialId_idx`(`credentialId`),
    INDEX `HostLocation_eventTypeId_idx`(`eventTypeId`),
    UNIQUE INDEX `HostLocation_userId_eventTypeId_key`(`userId`, `eventTypeId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `CalVideoSettings` (
    `eventTypeId` INTEGER NOT NULL,
    `disableRecordingForOrganizer` BOOLEAN NOT NULL DEFAULT false,
    `disableRecordingForGuests` BOOLEAN NOT NULL DEFAULT false,
    `enableAutomaticTranscription` BOOLEAN NOT NULL DEFAULT false,
    `enableAutomaticRecordingForOrganizer` BOOLEAN NOT NULL DEFAULT false,
    `redirectUrlOnExit` TEXT NULL,
    `disableTranscriptionForGuests` BOOLEAN NOT NULL DEFAULT false,
    `disableTranscriptionForOrganizer` BOOLEAN NOT NULL DEFAULT false,
    `requireEmailForGuests` BOOLEAN NOT NULL DEFAULT false,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    PRIMARY KEY (`eventTypeId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `VideoCallGuest` (
    `id` VARCHAR(191) NOT NULL,
    `bookingUid` VARCHAR(191) NOT NULL,
    `email` VARCHAR(191) NOT NULL,
    `name` TEXT NOT NULL,
    `joinedAt` DATETIME(3) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `VideoCallGuest_bookingUid_idx`(`bookingUid`),
    INDEX `VideoCallGuest_email_idx`(`email`),
    UNIQUE INDEX `VideoCallGuest_bookingUid_email_key`(`bookingUid`, `email`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `EventType` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `title` TEXT NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `interfaceLanguage` TEXT NULL,
    `position` INTEGER NOT NULL DEFAULT 0,
    `locations` JSON NULL,
    `length` INTEGER NOT NULL,
    `offsetStart` INTEGER NOT NULL DEFAULT 0,
    `hidden` BOOLEAN NOT NULL DEFAULT false,
    `userId` INTEGER NULL,
    `profileId` INTEGER NULL,
    `teamId` INTEGER NULL,
    `useEventLevelSelectedCalendars` BOOLEAN NOT NULL DEFAULT false,
    `eventName` TEXT NULL,
    `parentId` INTEGER NULL,
    `bookingFields` JSON NULL,
    `timeZone` TEXT NULL,
    `periodType` ENUM('unlimited', 'rolling', 'rolling_window', 'range') NOT NULL DEFAULT 'unlimited',
    `periodStartDate` DATETIME(3) NULL,
    `periodEndDate` DATETIME(3) NULL,
    `periodDays` INTEGER NULL,
    `periodCountCalendarDays` BOOLEAN NULL,
    `lockTimeZoneToggleOnBookingPage` BOOLEAN NOT NULL DEFAULT false,
    `lockedTimeZone` TEXT NULL,
    `requiresConfirmation` BOOLEAN NOT NULL DEFAULT false,
    `requiresConfirmationWillBlockSlot` BOOLEAN NOT NULL DEFAULT false,
    `requiresConfirmationForFreeEmail` BOOLEAN NOT NULL DEFAULT false,
    `requiresBookerEmailVerification` BOOLEAN NOT NULL DEFAULT false,
    `canSendCalVideoTranscriptionEmails` BOOLEAN NOT NULL DEFAULT true,
    `autoTranslateDescriptionEnabled` BOOLEAN NOT NULL DEFAULT false,
    `autoTranslateInstantMeetingTitleEnabled` BOOLEAN NOT NULL DEFAULT true,
    `recurringEvent` JSON NULL,
    `disableGuests` BOOLEAN NOT NULL DEFAULT false,
    `hideCalendarNotes` BOOLEAN NOT NULL DEFAULT false,
    `hideCalendarEventDetails` BOOLEAN NOT NULL DEFAULT false,
    `minimumBookingNotice` INTEGER NOT NULL DEFAULT 120,
    `beforeEventBuffer` INTEGER NOT NULL DEFAULT 0,
    `afterEventBuffer` INTEGER NOT NULL DEFAULT 0,
    `seatsPerTimeSlot` INTEGER NULL,
    `onlyShowFirstAvailableSlot` BOOLEAN NOT NULL DEFAULT false,
    `showOptimizedSlots` BOOLEAN NULL DEFAULT false,
    `disableCancelling` BOOLEAN NULL DEFAULT false,
    `disableRescheduling` BOOLEAN NULL DEFAULT false,
    `minimumRescheduleNotice` INTEGER NULL,
    `seatsShowAttendees` BOOLEAN NULL DEFAULT false,
    `seatsShowAvailabilityCount` BOOLEAN NULL DEFAULT true,
    `schedulingType` ENUM('roundRobin', 'collective', 'managed') NULL,
    `scheduleId` INTEGER NULL,
    `allowReschedulingCancelledBookings` BOOLEAN NULL DEFAULT false,
    `price` INTEGER NOT NULL DEFAULT 0,
    `currency` VARCHAR(255) NOT NULL DEFAULT 'usd',
    `slotInterval` INTEGER NULL,
    `metadata` JSON NULL,
    `successRedirectUrl` TEXT NULL,
    `forwardParamsSuccessRedirect` BOOLEAN NULL DEFAULT true,
    `bookingLimits` JSON NULL,
    `durationLimits` JSON NULL,
    `isInstantEvent` BOOLEAN NOT NULL DEFAULT false,
    `instantMeetingExpiryTimeOffsetInSeconds` INTEGER NOT NULL DEFAULT 90,
    `instantMeetingScheduleId` INTEGER NULL,
    `instantMeetingParameters` JSON NOT NULL,
    `assignAllTeamMembers` BOOLEAN NOT NULL DEFAULT false,
    `assignRRMembersUsingSegment` BOOLEAN NOT NULL DEFAULT false,
    `rrSegmentQueryValue` JSON NULL,
    `useEventTypeDestinationCalendarEmail` BOOLEAN NOT NULL DEFAULT false,
    `isRRWeightsEnabled` BOOLEAN NOT NULL DEFAULT false,
    `maxLeadThreshold` INTEGER NULL,
    `includeNoShowInRRCalculation` BOOLEAN NOT NULL DEFAULT false,
    `allowReschedulingPastBookings` BOOLEAN NOT NULL DEFAULT false,
    `hideOrganizerEmail` BOOLEAN NOT NULL DEFAULT false,
    `maxActiveBookingsPerBooker` INTEGER NULL,
    `maxActiveBookingPerBookerOfferReschedule` BOOLEAN NOT NULL DEFAULT false,
    `customReplyToEmail` TEXT NULL,
    `eventTypeColor` JSON NULL,
    `rescheduleWithSameRoundRobinHost` BOOLEAN NOT NULL DEFAULT false,
    `secondaryEmailId` INTEGER NULL,
    `useBookerTimezone` BOOLEAN NOT NULL DEFAULT false,
    `restrictionScheduleId` INTEGER NULL,
    `bookingRequiresAuthentication` BOOLEAN NOT NULL DEFAULT false,
    `rrHostSubsetEnabled` BOOLEAN NOT NULL DEFAULT false,
    `requiresCancellationReason` ENUM('MANDATORY_BOTH', 'MANDATORY_HOST_ONLY', 'MANDATORY_ATTENDEE_ONLY', 'OPTIONAL_BOTH') NULL DEFAULT 'MANDATORY_HOST_ONLY',
    `enablePerHostLocations` BOOLEAN NOT NULL DEFAULT false,
    `createdAt` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NULL,

    INDEX `EventType_userId_idx`(`userId`),
    INDEX `EventType_teamId_idx`(`teamId`),
    INDEX `EventType_profileId_idx`(`profileId`),
    INDEX `EventType_scheduleId_idx`(`scheduleId`),
    INDEX `EventType_secondaryEmailId_idx`(`secondaryEmailId`),
    INDEX `EventType_parentId_idx`(`parentId`),
    INDEX `EventType_parentId_teamId_idx`(`parentId`, `teamId`),
    INDEX `EventType_restrictionScheduleId_idx`(`restrictionScheduleId`),
    UNIQUE INDEX `EventType_userId_slug_key`(`userId`, `slug`),
    UNIQUE INDEX `EventType_teamId_slug_key`(`teamId`, `slug`),
    UNIQUE INDEX `EventType_userId_parentId_key`(`userId`, `parentId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Credential` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `type` TEXT NOT NULL,
    `key` JSON NOT NULL,
    `encryptedKey` TEXT NULL,
    `userId` INTEGER NULL,
    `teamId` INTEGER NULL,
    `appId` VARCHAR(191) NULL,
    `subscriptionId` VARCHAR(191) NULL,
    `paymentStatus` TEXT NULL,
    `billingCycleStart` INTEGER NULL,
    `invalid` BOOLEAN NULL DEFAULT false,
    `delegationCredentialId` VARCHAR(191) NULL,

    INDEX `Credential_appId_idx`(`appId`),
    INDEX `Credential_subscriptionId_idx`(`subscriptionId`),
    INDEX `Credential_invalid_idx`(`invalid`),
    INDEX `Credential_userId_delegationCredentialId_idx`(`userId`, `delegationCredentialId`),
    INDEX `Credential_teamId_idx`(`teamId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `DestinationCalendar` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `integration` TEXT NOT NULL,
    `externalId` TEXT NOT NULL,
    `primaryEmail` TEXT NULL,
    `userId` INTEGER NULL,
    `eventTypeId` INTEGER NULL,
    `credentialId` INTEGER NULL,
    `createdAt` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NULL,
    `delegationCredentialId` VARCHAR(191) NULL,
    `customCalendarReminder` INTEGER NULL,

    UNIQUE INDEX `DestinationCalendar_userId_key`(`userId`),
    UNIQUE INDEX `DestinationCalendar_eventTypeId_key`(`eventTypeId`),
    INDEX `DestinationCalendar_userId_idx`(`userId`),
    INDEX `DestinationCalendar_eventTypeId_idx`(`eventTypeId`),
    INDEX `DestinationCalendar_credentialId_idx`(`credentialId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `UserPassword` (
    `hash` TEXT NOT NULL,
    `userId` INTEGER NOT NULL,

    UNIQUE INDEX `UserPassword_userId_key`(`userId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `TravelSchedule` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `userId` INTEGER NOT NULL,
    `timeZone` TEXT NOT NULL,
    `startDate` DATETIME(3) NOT NULL,
    `endDate` DATETIME(3) NULL,
    `prevTimeZone` TEXT NULL,

    INDEX `TravelSchedule_startDate_idx`(`startDate`),
    INDEX `TravelSchedule_endDate_idx`(`endDate`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `users` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `uuid` CHAR(36) NOT NULL,
    `username` VARCHAR(191) NULL,
    `name` TEXT NULL,
    `email` VARCHAR(191) NOT NULL,
    `emailVerified` DATETIME(3) NULL,
    `bio` TEXT NULL,
    `avatarUrl` TEXT NULL,
    `timeZone` VARCHAR(255) NOT NULL DEFAULT 'Europe/London',
    `weekStart` VARCHAR(255) NOT NULL DEFAULT 'Sunday',
    `bufferTime` INTEGER NOT NULL DEFAULT 0,
    `hideBranding` BOOLEAN NOT NULL DEFAULT false,
    `theme` TEXT NULL,
    `appTheme` TEXT NULL,
    `created` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `trialEndsAt` DATETIME(3) NULL,
    `lastActiveAt` DATETIME(3) NULL,
    `defaultScheduleId` INTEGER NULL,
    `completedOnboarding` BOOLEAN NOT NULL DEFAULT false,
    `locale` TEXT NULL,
    `timeFormat` INTEGER NULL DEFAULT 12,
    `twoFactorSecret` TEXT NULL,
    `twoFactorEnabled` BOOLEAN NOT NULL DEFAULT false,
    `backupCodes` TEXT NULL,
    `identityProvider` ENUM('CAL', 'GOOGLE', 'SAML', 'AZUREAD') NOT NULL DEFAULT 'CAL',
    `identityProviderId` VARCHAR(191) NULL,
    `invitedTo` INTEGER NULL,
    `brandColor` TEXT NULL,
    `darkBrandColor` TEXT NULL,
    `allowDynamicBooking` BOOLEAN NULL DEFAULT true,
    `allowSEOIndexing` BOOLEAN NULL DEFAULT true,
    `receiveMonthlyDigestEmail` BOOLEAN NULL DEFAULT true,
    `requiresBookerEmailVerification` BOOLEAN NULL DEFAULT false,
    `metadata` JSON NULL,
    `verified` BOOLEAN NULL DEFAULT false,
    `role` ENUM('USER', 'ADMIN') NOT NULL DEFAULT 'USER',
    `organizationId` INTEGER NULL,
    `locked` BOOLEAN NOT NULL DEFAULT false,
    `movedToProfileId` INTEGER NULL,
    `isPlatformManaged` BOOLEAN NOT NULL DEFAULT false,
    `smsLockState` ENUM('LOCKED', 'UNLOCKED', 'REVIEW_NEEDED') NOT NULL DEFAULT 'UNLOCKED',
    `smsLockReviewedByAdmin` BOOLEAN NOT NULL DEFAULT false,
    `referralLinkId` TEXT NULL,
    `creationSource` ENUM('api_v1', 'api_v2', 'webapp') NULL,
    `autoOptInFeatures` BOOLEAN NOT NULL DEFAULT false,

    UNIQUE INDEX `users_uuid_key`(`uuid`),
    INDEX `users_username_idx`(`username`),
    INDEX `users_emailVerified_idx`(`emailVerified`),
    INDEX `users_identityProvider_idx`(`identityProvider`),
    INDEX `users_identityProviderId_idx`(`identityProviderId`),
    UNIQUE INDEX `users_email_key`(`email`),
    UNIQUE INDEX `users_email_username_key`(`email`, `username`),
    UNIQUE INDEX `users_username_organizationId_key`(`username`, `organizationId`),
    UNIQUE INDEX `users_movedToProfileId_key`(`movedToProfileId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `NotificationsSubscriptions` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `userId` INTEGER NOT NULL,
    `subscription` TEXT NOT NULL,

    INDEX `NotificationsSubscriptions_userId_subscription_idx`(`userId`, `subscription`(191)),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Profile` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `uid` VARCHAR(191) NOT NULL,
    `userId` INTEGER NOT NULL,
    `organizationId` INTEGER NOT NULL,
    `username` VARCHAR(191) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `Profile_uid_idx`(`uid`),
    INDEX `Profile_userId_idx`(`userId`),
    INDEX `Profile_organizationId_idx`(`organizationId`),
    UNIQUE INDEX `Profile_userId_organizationId_key`(`userId`, `organizationId`),
    UNIQUE INDEX `Profile_username_organizationId_key`(`username`, `organizationId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Team` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` TEXT NOT NULL,
    `slug` VARCHAR(191) NULL,
    `logoUrl` TEXT NULL,
    `calVideoLogo` TEXT NULL,
    `appLogo` TEXT NULL,
    `appIconLogo` TEXT NULL,
    `bio` TEXT NULL,
    `hideBranding` BOOLEAN NOT NULL DEFAULT false,
    `hideTeamProfileLink` BOOLEAN NOT NULL DEFAULT false,
    `isPrivate` BOOLEAN NOT NULL DEFAULT false,
    `hideBookATeamMember` BOOLEAN NOT NULL DEFAULT false,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `metadata` JSON NULL,
    `theme` TEXT NULL,
    `rrResetInterval` ENUM('MONTH', 'DAY') NULL DEFAULT 'MONTH',
    `rrTimestampBasis` ENUM('CREATED_AT', 'START_TIME') NOT NULL DEFAULT 'CREATED_AT',
    `brandColor` TEXT NULL,
    `darkBrandColor` TEXT NULL,
    `bannerUrl` TEXT NULL,
    `parentId` INTEGER NULL,
    `timeFormat` INTEGER NULL,
    `timeZone` VARCHAR(255) NOT NULL DEFAULT 'Europe/London',
    `weekStart` VARCHAR(255) NOT NULL DEFAULT 'Sunday',
    `isOrganization` BOOLEAN NOT NULL DEFAULT false,
    `pendingPayment` BOOLEAN NOT NULL DEFAULT false,
    `isPlatform` BOOLEAN NOT NULL DEFAULT false,
    `createdByOAuthClientId` VARCHAR(191) NULL,
    `smsLockState` ENUM('LOCKED', 'UNLOCKED', 'REVIEW_NEEDED') NOT NULL DEFAULT 'UNLOCKED',
    `smsLockReviewedByAdmin` BOOLEAN NOT NULL DEFAULT false,
    `bookingLimits` JSON NULL,
    `includeManagedEventsInLimits` BOOLEAN NOT NULL DEFAULT false,
    `autoOptInFeatures` BOOLEAN NOT NULL DEFAULT false,

    INDEX `Team_parentId_idx`(`parentId`),
    UNIQUE INDEX `Team_slug_parentId_key`(`slug`, `parentId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `CreditBalance` (
    `id` VARCHAR(191) NOT NULL,
    `teamId` INTEGER NULL,
    `userId` INTEGER NULL,
    `additionalCredits` INTEGER NOT NULL DEFAULT 0,
    `limitReachedAt` DATETIME(3) NULL,
    `warningSentAt` DATETIME(3) NULL,

    UNIQUE INDEX `CreditBalance_teamId_key`(`teamId`),
    UNIQUE INDEX `CreditBalance_userId_key`(`userId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `CreditPurchaseLog` (
    `id` VARCHAR(191) NOT NULL,
    `creditBalanceId` VARCHAR(191) NOT NULL,
    `credits` INTEGER NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `CreditExpenseLog` (
    `id` VARCHAR(191) NOT NULL,
    `creditBalanceId` VARCHAR(191) NOT NULL,
    `bookingUid` VARCHAR(191) NULL,
    `credits` INTEGER NULL,
    `creditType` ENUM('MONTHLY', 'ADDITIONAL') NOT NULL,
    `date` DATETIME(3) NOT NULL,
    `smsSid` TEXT NULL,
    `smsSegments` INTEGER NULL,
    `phoneNumber` TEXT NULL,
    `email` TEXT NULL,
    `callDuration` INTEGER NULL,
    `creditFor` ENUM('SMS', 'CAL_AI_PHONE_CALL') NULL,
    `externalRef` VARCHAR(191) NULL,

    UNIQUE INDEX `CreditExpenseLog_externalRef_key`(`externalRef`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `OrganizationSettings` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `organizationId` INTEGER NOT NULL,
    `isOrganizationConfigured` BOOLEAN NOT NULL DEFAULT false,
    `isOrganizationVerified` BOOLEAN NOT NULL DEFAULT false,
    `orgAutoAcceptEmail` TEXT NOT NULL,
    `lockEventTypeCreationForUsers` BOOLEAN NOT NULL DEFAULT false,
    `adminGetsNoSlotsNotification` BOOLEAN NOT NULL DEFAULT false,
    `isAdminReviewed` BOOLEAN NOT NULL DEFAULT false,
    `isAdminAPIEnabled` BOOLEAN NOT NULL DEFAULT false,
    `allowSEOIndexing` BOOLEAN NOT NULL DEFAULT false,
    `orgProfileRedirectsToVerifiedDomain` BOOLEAN NOT NULL DEFAULT false,
    `disablePhoneOnlySMSNotifications` BOOLEAN NOT NULL DEFAULT false,
    `disableAutofillOnBookingPage` BOOLEAN NOT NULL DEFAULT false,
    `orgAutoJoinOnSignup` BOOLEAN NOT NULL DEFAULT true,
    `disableAttendeeConfirmationEmail` BOOLEAN NOT NULL DEFAULT false,
    `disableAttendeeCancellationEmail` BOOLEAN NOT NULL DEFAULT false,
    `disableAttendeeRescheduledEmail` BOOLEAN NOT NULL DEFAULT false,
    `disableAttendeeRequestEmail` BOOLEAN NOT NULL DEFAULT false,
    `disableAttendeeReassignedEmail` BOOLEAN NOT NULL DEFAULT false,
    `disableAttendeeAwaitingPaymentEmail` BOOLEAN NOT NULL DEFAULT false,
    `disableAttendeeRescheduleRequestEmail` BOOLEAN NOT NULL DEFAULT false,
    `disableAttendeeLocationChangeEmail` BOOLEAN NOT NULL DEFAULT false,
    `disableAttendeeNewEventEmail` BOOLEAN NOT NULL DEFAULT false,

    UNIQUE INDEX `OrganizationSettings_organizationId_key`(`organizationId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Membership` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `teamId` INTEGER NOT NULL,
    `userId` INTEGER NOT NULL,
    `accepted` BOOLEAN NOT NULL DEFAULT false,
    `role` ENUM('MEMBER', 'ADMIN', 'OWNER') NOT NULL,
    `customRoleId` VARCHAR(191) NULL,
    `createdAt` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NULL,

    INDEX `Membership_teamId_idx`(`teamId`),
    INDEX `Membership_userId_idx`(`userId`),
    INDEX `Membership_accepted_idx`(`accepted`),
    INDEX `Membership_role_idx`(`role`),
    INDEX `Membership_customRoleId_idx`(`customRoleId`),
    UNIQUE INDEX `Membership_userId_teamId_key`(`userId`, `teamId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `VerificationToken` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `identifier` VARCHAR(191) NOT NULL,
    `token` VARCHAR(191) NOT NULL,
    `expires` DATETIME(3) NOT NULL,
    `expiresInDays` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `teamId` INTEGER NULL,
    `secondaryEmailId` INTEGER NULL,

    UNIQUE INDEX `VerificationToken_token_key`(`token`),
    INDEX `VerificationToken_token_idx`(`token`),
    INDEX `VerificationToken_teamId_idx`(`teamId`),
    INDEX `VerificationToken_secondaryEmailId_idx`(`secondaryEmailId`),
    UNIQUE INDEX `VerificationToken_identifier_token_key`(`identifier`, `token`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `InstantMeetingToken` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `token` VARCHAR(191) NOT NULL,
    `expires` DATETIME(3) NOT NULL,
    `teamId` INTEGER NOT NULL,
    `bookingId` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `InstantMeetingToken_token_key`(`token`),
    UNIQUE INDEX `InstantMeetingToken_bookingId_key`(`bookingId`),
    INDEX `InstantMeetingToken_token_idx`(`token`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `BookingReference` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `type` VARCHAR(191) NOT NULL,
    `uid` VARCHAR(191) NOT NULL,
    `meetingId` TEXT NULL,
    `thirdPartyRecurringEventId` TEXT NULL,
    `meetingPassword` TEXT NULL,
    `meetingUrl` TEXT NULL,
    `bookingId` INTEGER NULL,
    `externalCalendarId` TEXT NULL,
    `deleted` BOOLEAN NULL,
    `credentialId` INTEGER NULL,
    `delegationCredentialId` VARCHAR(191) NULL,

    INDEX `BookingReference_bookingId_idx`(`bookingId`),
    INDEX `BookingReference_type_idx`(`type`),
    INDEX `BookingReference_uid_idx`(`uid`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Attendee` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `email` VARCHAR(191) NOT NULL,
    `name` TEXT NOT NULL,
    `timeZone` TEXT NOT NULL,
    `phoneNumber` TEXT NULL,
    `locale` VARCHAR(255) NULL DEFAULT 'en',
    `bookingId` INTEGER NULL,
    `noShow` BOOLEAN NULL DEFAULT false,

    INDEX `Attendee_email_idx`(`email`),
    INDEX `Attendee_bookingId_idx`(`bookingId`),
    INDEX `Attendee_email_bookingId_idx`(`email`, `bookingId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Booking` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `uid` VARCHAR(191) NOT NULL,
    `idempotencyKey` VARCHAR(191) NULL,
    `userId` INTEGER NULL,
    `userPrimaryEmail` TEXT NULL,
    `eventTypeId` INTEGER NULL,
    `title` TEXT NOT NULL,
    `description` TEXT NULL,
    `customInputs` JSON NULL,
    `responses` JSON NULL,
    `startTime` DATETIME(3) NOT NULL,
    `endTime` DATETIME(3) NOT NULL,
    `location` TEXT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NULL,
    `status` ENUM('cancelled', 'accepted', 'rejected', 'pending', 'awaiting_host') NOT NULL DEFAULT 'accepted',
    `paid` BOOLEAN NOT NULL DEFAULT false,
    `destinationCalendarId` INTEGER NULL,
    `cancellationReason` TEXT NULL,
    `rejectionReason` TEXT NULL,
    `reassignReason` TEXT NULL,
    `reassignById` INTEGER NULL,
    `dynamicEventSlugRef` TEXT NULL,
    `dynamicGroupSlugRef` TEXT NULL,
    `rescheduled` BOOLEAN NULL,
    `fromReschedule` VARCHAR(191) NULL,
    `recurringEventId` VARCHAR(191) NULL,
    `smsReminderNumber` TEXT NULL,
    `scheduledJobs` JSON NOT NULL,
    `metadata` JSON NULL,
    `isRecorded` BOOLEAN NOT NULL DEFAULT false,
    `iCalUID` VARCHAR(255) NULL DEFAULT '',
    `iCalSequence` INTEGER NOT NULL DEFAULT 0,
    `rating` INTEGER NULL,
    `ratingFeedback` TEXT NULL,
    `noShowHost` BOOLEAN NULL DEFAULT false,
    `oneTimePassword` VARCHAR(191) NULL,
    `cancelledBy` TEXT NULL,
    `rescheduledBy` TEXT NULL,
    `creationSource` ENUM('api_v1', 'api_v2', 'webapp') NULL,

    UNIQUE INDEX `Booking_uid_key`(`uid`),
    UNIQUE INDEX `Booking_idempotencyKey_key`(`idempotencyKey`),
    UNIQUE INDEX `Booking_oneTimePassword_key`(`oneTimePassword`),
    INDEX `Booking_eventTypeId_idx`(`eventTypeId`),
    INDEX `Booking_userId_idx`(`userId`),
    INDEX `Booking_destinationCalendarId_idx`(`destinationCalendarId`),
    INDEX `Booking_recurringEventId_idx`(`recurringEventId`),
    INDEX `Booking_uid_idx`(`uid`),
    INDEX `Booking_status_idx`(`status`),
    INDEX `Booking_startTime_endTime_status_idx`(`startTime`, `endTime`, `status`),
    INDEX `Booking_fromReschedule_idx`(`fromReschedule`),
    INDEX `Booking_userId_endTime_idx`(`userId`, `endTime`),
    INDEX `Booking_userId_status_startTime_idx`(`userId`, `status`, `startTime`),
    INDEX `Booking_eventTypeId_status_idx`(`eventTypeId`, `status`),
    INDEX `Booking_userId_createdAt_idx`(`userId`, `createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Tracking` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `bookingId` INTEGER NOT NULL,
    `utm_source` TEXT NULL,
    `utm_medium` TEXT NULL,
    `utm_campaign` TEXT NULL,
    `utm_term` TEXT NULL,
    `utm_content` TEXT NULL,

    UNIQUE INDEX `Tracking_bookingId_key`(`bookingId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Schedule` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `userId` INTEGER NOT NULL,
    `name` TEXT NOT NULL,
    `timeZone` TEXT NULL,

    INDEX `Schedule_userId_idx`(`userId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Availability` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `userId` INTEGER NULL,
    `eventTypeId` INTEGER NULL,
    `days` JSON NOT NULL,
    `startTime` TIME NOT NULL,
    `endTime` TIME NOT NULL,
    `date` DATE NULL,
    `scheduleId` INTEGER NULL,

    INDEX `Availability_userId_idx`(`userId`),
    INDEX `Availability_eventTypeId_idx`(`eventTypeId`),
    INDEX `Availability_scheduleId_idx`(`scheduleId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `SelectedCalendar` (
    `id` VARCHAR(191) NOT NULL,
    `userId` INTEGER NOT NULL,
    `integration` VARCHAR(191) NOT NULL,
    `externalId` VARCHAR(512) NOT NULL,
    `credentialId` INTEGER NULL,
    `createdAt` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NULL,
    `googleChannelId` VARCHAR(191) NULL,
    `googleChannelKind` TEXT NULL,
    `googleChannelResourceId` TEXT NULL,
    `googleChannelResourceUri` TEXT NULL,
    `googleChannelExpiration` VARCHAR(191) NULL,
    `channelId` VARCHAR(191) NULL,
    `channelKind` TEXT NULL,
    `channelResourceId` TEXT NULL,
    `channelResourceUri` TEXT NULL,
    `channelExpiration` TIMESTAMP(3) NULL,
    `syncSubscribedAt` TIMESTAMP(3) NULL,
    `syncSubscribedErrorAt` TIMESTAMP(3) NULL,
    `syncSubscribedErrorCount` INTEGER NOT NULL DEFAULT 0,
    `syncToken` TEXT NULL,
    `syncedAt` DATETIME(3) NULL,
    `syncErrorAt` DATETIME(3) NULL,
    `syncErrorCount` INTEGER NULL DEFAULT 0,
    `delegationCredentialId` VARCHAR(191) NULL,
    `error` TEXT NULL,
    `lastErrorAt` DATETIME(3) NULL,
    `watchAttempts` INTEGER NOT NULL DEFAULT 0,
    `unwatchAttempts` INTEGER NOT NULL DEFAULT 0,
    `maxAttempts` INTEGER NOT NULL DEFAULT 3,
    `eventTypeId` INTEGER NULL,

    INDEX `SelectedCalendar_userId_idx`(`userId`),
    INDEX `SelectedCalendar_externalId_idx`(`externalId`),
    INDEX `SelectedCalendar_eventTypeId_idx`(`eventTypeId`),
    INDEX `SelectedCalendar_credentialId_idx`(`credentialId`),
    INDEX `SelectedCalendar_channelId_idx`(`channelId`),
    INDEX `SelectedCalendar_watch_idx`(`integration`, `googleChannelExpiration`, `error`(100), `watchAttempts`, `maxAttempts`),
    INDEX `SelectedCalendar_unwatch_idx`(`integration`, `googleChannelExpiration`, `error`(100), `unwatchAttempts`, `maxAttempts`),
    UNIQUE INDEX `SelectedCalendar_userId_integration_externalId_eventTypeId_key`(`userId`, `integration`, `externalId`, `eventTypeId`),
    UNIQUE INDEX `SelectedCalendar_googleChannelId_eventTypeId_key`(`googleChannelId`, `eventTypeId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `EventTypeCustomInput` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `eventTypeId` INTEGER NOT NULL,
    `label` TEXT NOT NULL,
    `type` ENUM('text', 'textLong', 'number', 'bool', 'radio', 'phone') NOT NULL,
    `options` JSON NULL,
    `required` BOOLEAN NOT NULL,
    `placeholder` VARCHAR(255) NOT NULL DEFAULT '',

    INDEX `EventTypeCustomInput_eventTypeId_idx`(`eventTypeId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ResetPasswordRequest` (
    `id` VARCHAR(191) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `email` TEXT NOT NULL,
    `expires` DATETIME(3) NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ReminderMail` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `referenceId` INTEGER NOT NULL,
    `reminderType` ENUM('PENDING_BOOKING_CONFIRMATION') NOT NULL,
    `elapsedMinutes` INTEGER NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `ReminderMail_referenceId_idx`(`referenceId`),
    INDEX `ReminderMail_reminderType_idx`(`reminderType`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Payment` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `uid` VARCHAR(191) NOT NULL,
    `appId` VARCHAR(191) NULL,
    `bookingId` INTEGER NOT NULL,
    `amount` INTEGER NOT NULL,
    `fee` INTEGER NOT NULL,
    `currency` TEXT NOT NULL,
    `success` BOOLEAN NOT NULL,
    `refunded` BOOLEAN NOT NULL,
    `data` JSON NOT NULL,
    `externalId` VARCHAR(191) NOT NULL,
    `paymentOption` ENUM('ON_BOOKING', 'HOLD') NULL DEFAULT 'ON_BOOKING',

    UNIQUE INDEX `Payment_uid_key`(`uid`),
    UNIQUE INDEX `Payment_externalId_key`(`externalId`),
    INDEX `Payment_bookingId_idx`(`bookingId`),
    INDEX `Payment_externalId_idx`(`externalId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Webhook` (
    `id` VARCHAR(191) NOT NULL,
    `userId` INTEGER NULL,
    `teamId` INTEGER NULL,
    `eventTypeId` INTEGER NULL,
    `platformOAuthClientId` VARCHAR(191) NULL,
    `subscriberUrl` VARCHAR(512) NOT NULL,
    `payloadTemplate` TEXT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `active` BOOLEAN NOT NULL DEFAULT true,
    `eventTriggers` JSON NOT NULL,
    `appId` VARCHAR(191) NULL,
    `secret` TEXT NULL,
    `platform` BOOLEAN NOT NULL DEFAULT false,
    `time` INTEGER NULL,
    `timeUnit` ENUM('day', 'hour', 'minute') NULL,
    `version` VARCHAR(255) NOT NULL DEFAULT '2021-10-20',

    UNIQUE INDEX `Webhook_id_key`(`id`),
    INDEX `Webhook_active_idx`(`active`),
    UNIQUE INDEX `Webhook_userId_subscriberUrl_key`(`userId`, `subscriberUrl`),
    UNIQUE INDEX `Webhook_platformOAuthClientId_subscriberUrl_key`(`platformOAuthClientId`, `subscriberUrl`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ApiKey` (
    `id` VARCHAR(191) NOT NULL,
    `userId` INTEGER NOT NULL,
    `teamId` INTEGER NULL,
    `note` TEXT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `expiresAt` DATETIME(3) NULL,
    `lastUsedAt` DATETIME(3) NULL,
    `hashedKey` VARCHAR(191) NOT NULL,
    `appId` VARCHAR(191) NULL,

    UNIQUE INDEX `ApiKey_id_key`(`id`),
    UNIQUE INDEX `ApiKey_hashedKey_key`(`hashedKey`),
    INDEX `ApiKey_userId_idx`(`userId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `RateLimit` (
    `id` VARCHAR(191) NOT NULL,
    `name` TEXT NOT NULL,
    `apiKeyId` VARCHAR(191) NOT NULL,
    `ttl` INTEGER NOT NULL,
    `limit` INTEGER NOT NULL,
    `blockDuration` INTEGER NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `RateLimit_apiKeyId_idx`(`apiKeyId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `HashedLink` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `link` VARCHAR(191) NOT NULL,
    `eventTypeId` INTEGER NOT NULL,
    `expiresAt` DATETIME(3) NULL,
    `maxUsageCount` INTEGER NOT NULL DEFAULT 1,
    `usageCount` INTEGER NOT NULL DEFAULT 0,

    UNIQUE INDEX `HashedLink_link_key`(`link`),
    INDEX `HashedLink_eventTypeId_idx`(`eventTypeId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Account` (
    `id` VARCHAR(191) NOT NULL,
    `userId` INTEGER NOT NULL,
    `type` VARCHAR(191) NOT NULL,
    `provider` VARCHAR(191) NOT NULL,
    `providerAccountId` VARCHAR(191) NOT NULL,
    `providerEmail` TEXT NULL,
    `refresh_token` TEXT NULL,
    `access_token` TEXT NULL,
    `expires_at` INTEGER NULL,
    `token_type` TEXT NULL,
    `scope` TEXT NULL,
    `id_token` TEXT NULL,
    `session_state` TEXT NULL,

    INDEX `Account_userId_idx`(`userId`),
    INDEX `Account_type_idx`(`type`),
    UNIQUE INDEX `Account_provider_providerAccountId_key`(`provider`, `providerAccountId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Session` (
    `id` VARCHAR(191) NOT NULL,
    `sessionToken` VARCHAR(191) NOT NULL,
    `userId` INTEGER NOT NULL,
    `expires` DATETIME(3) NOT NULL,

    UNIQUE INDEX `Session_sessionToken_key`(`sessionToken`),
    INDEX `Session_userId_idx`(`userId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `App` (
    `slug` VARCHAR(191) NOT NULL,
    `dirName` VARCHAR(191) NOT NULL,
    `keys` JSON NULL,
    `categories` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `enabled` BOOLEAN NOT NULL DEFAULT false,

    UNIQUE INDEX `App_slug_key`(`slug`),
    UNIQUE INDEX `App_dirName_key`(`dirName`),
    INDEX `App_enabled_idx`(`enabled`),
    PRIMARY KEY (`slug`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Feedback` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `date` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `userId` INTEGER NOT NULL,
    `rating` VARCHAR(191) NOT NULL,
    `comment` TEXT NULL,

    INDEX `Feedback_userId_idx`(`userId`),
    INDEX `Feedback_rating_idx`(`rating`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Deployment` (
    `id` INTEGER NOT NULL DEFAULT 1,
    `logo` TEXT NULL,
    `theme` JSON NULL,
    `licenseKey` TEXT NULL,
    `signatureTokenEncrypted` TEXT NULL,
    `agreedLicenseAt` DATETIME(3) NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `WebhookScheduledTriggers` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `jobName` TEXT NULL,
    `subscriberUrl` TEXT NOT NULL,
    `payload` TEXT NOT NULL,
    `startAfter` DATETIME(3) NOT NULL,
    `retryCount` INTEGER NOT NULL DEFAULT 0,
    `createdAt` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP(3),
    `appId` TEXT NULL,
    `webhookId` VARCHAR(191) NULL,
    `bookingId` INTEGER NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `BookingSeat` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `referenceUid` VARCHAR(191) NOT NULL,
    `bookingId` INTEGER NOT NULL,
    `attendeeId` INTEGER NOT NULL,
    `data` JSON NULL,
    `metadata` JSON NULL,

    UNIQUE INDEX `BookingSeat_referenceUid_key`(`referenceUid`),
    UNIQUE INDEX `BookingSeat_attendeeId_key`(`attendeeId`),
    INDEX `BookingSeat_bookingId_idx`(`bookingId`),
    INDEX `BookingSeat_attendeeId_idx`(`attendeeId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `VerifiedNumber` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `userId` INTEGER NULL,
    `teamId` INTEGER NULL,
    `phoneNumber` TEXT NOT NULL,

    INDEX `VerifiedNumber_userId_idx`(`userId`),
    INDEX `VerifiedNumber_teamId_idx`(`teamId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `VerifiedEmail` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `userId` INTEGER NULL,
    `teamId` INTEGER NULL,
    `email` TEXT NOT NULL,

    INDEX `VerifiedEmail_userId_idx`(`userId`),
    INDEX `VerifiedEmail_teamId_idx`(`teamId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Feature` (
    `slug` VARCHAR(191) NOT NULL,
    `enabled` BOOLEAN NOT NULL DEFAULT false,
    `description` TEXT NULL,
    `type` ENUM('RELEASE', 'EXPERIMENT', 'OPERATIONAL', 'KILL_SWITCH', 'PERMISSION') NULL DEFAULT 'RELEASE',
    `stale` BOOLEAN NULL DEFAULT false,
    `lastUsedAt` DATETIME(3) NULL,
    `createdAt` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedBy` INTEGER NULL,

    UNIQUE INDEX `Feature_slug_key`(`slug`),
    INDEX `Feature_enabled_idx`(`enabled`),
    INDEX `Feature_stale_idx`(`stale`),
    PRIMARY KEY (`slug`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `UserFeatures` (
    `userId` INTEGER NOT NULL,
    `featureId` VARCHAR(191) NOT NULL,
    `enabled` BOOLEAN NOT NULL,
    `assignedAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `assignedBy` TEXT NOT NULL,
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `UserFeatures_userId_featureId_idx`(`userId`, `featureId`),
    PRIMARY KEY (`userId`, `featureId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `TeamFeatures` (
    `teamId` INTEGER NOT NULL,
    `featureId` VARCHAR(191) NOT NULL,
    `enabled` BOOLEAN NOT NULL,
    `assignedAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `assignedBy` TEXT NOT NULL,
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `TeamFeatures_teamId_featureId_idx`(`teamId`, `featureId`),
    PRIMARY KEY (`teamId`, `featureId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `SelectedSlots` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `eventTypeId` INTEGER NOT NULL,
    `userId` INTEGER NOT NULL,
    `slotUtcStartDate` DATETIME(3) NOT NULL,
    `slotUtcEndDate` DATETIME(3) NOT NULL,
    `uid` VARCHAR(191) NOT NULL,
    `releaseAt` DATETIME(3) NOT NULL,
    `isSeat` BOOLEAN NOT NULL DEFAULT false,

    UNIQUE INDEX `SelectedSlots_userId_slotUtcStartDate_slotUtcEndDate_uid_key`(`userId`, `slotUtcStartDate`, `slotUtcEndDate`, `uid`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `OAuthClient` (
    `clientId` VARCHAR(191) NOT NULL,
    `redirectUri` TEXT NOT NULL,
    `clientSecret` TEXT NULL,
    `clientType` ENUM('confidential', 'public') NOT NULL DEFAULT 'confidential',
    `name` TEXT NOT NULL,
    `purpose` TEXT NULL,
    `logo` TEXT NULL,
    `websiteUrl` TEXT NULL,
    `rejectionReason` TEXT NULL,
    `isTrusted` BOOLEAN NOT NULL DEFAULT false,
    `status` ENUM('pending', 'approved', 'rejected') NOT NULL DEFAULT 'approved',
    `userId` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `OAuthClient_clientId_key`(`clientId`),
    INDEX `OAuthClient_userId_idx`(`userId`),
    PRIMARY KEY (`clientId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `AccessCode` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `code` TEXT NOT NULL,
    `clientId` VARCHAR(191) NULL,
    `expiresAt` DATETIME(3) NOT NULL,
    `scopes` JSON NOT NULL,
    `userId` INTEGER NULL,
    `teamId` INTEGER NULL,
    `codeChallenge` TEXT NULL,
    `codeChallengeMethod` VARCHAR(255) NULL DEFAULT 'S256',

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `CalendarCache` (
    `id` VARCHAR(255) NULL,
    `key` VARCHAR(512) NOT NULL,
    `value` JSON NOT NULL,
    `expiresAt` DATETIME(3) NOT NULL,
    `updatedAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `credentialId` INTEGER NOT NULL,
    `userId` INTEGER NULL,

    INDEX `CalendarCache_userId_key_idx`(`userId`, `key`),
    UNIQUE INDEX `CalendarCache_credentialId_key_key`(`credentialId`, `key`),
    PRIMARY KEY (`credentialId`, `key`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `TempOrgRedirect` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `from` VARCHAR(191) NOT NULL,
    `fromOrgId` INTEGER NOT NULL,
    `type` ENUM('user-event-type', 'team-event-type', 'user', 'team') NOT NULL,
    `toUrl` TEXT NOT NULL,
    `enabled` BOOLEAN NOT NULL DEFAULT true,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `TempOrgRedirect_from_type_fromOrgId_key`(`from`, `type`, `fromOrgId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `avatars` (
    `teamId` INTEGER NOT NULL DEFAULT 0,
    `userId` INTEGER NOT NULL DEFAULT 0,
    `data` TEXT NOT NULL,
    `objectKey` VARCHAR(191) NOT NULL,
    `isBanner` BOOLEAN NOT NULL DEFAULT false,

    UNIQUE INDEX `avatars_objectKey_key`(`objectKey`),
    UNIQUE INDEX `avatars_teamId_userId_isBanner_key`(`teamId`, `userId`, `isBanner`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `OutOfOfficeEntry` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `uuid` VARCHAR(191) NOT NULL,
    `start` DATETIME(3) NOT NULL,
    `end` DATETIME(3) NOT NULL,
    `notes` TEXT NULL,
    `showNotePublicly` BOOLEAN NOT NULL DEFAULT false,
    `userId` INTEGER NOT NULL,
    `toUserId` INTEGER NULL,
    `reasonId` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `OutOfOfficeEntry_uuid_key`(`uuid`),
    INDEX `OutOfOfficeEntry_uuid_idx`(`uuid`),
    INDEX `OutOfOfficeEntry_userId_idx`(`userId`),
    INDEX `OutOfOfficeEntry_toUserId_idx`(`toUserId`),
    INDEX `OutOfOfficeEntry_start_end_idx`(`start`, `end`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `OutOfOfficeReason` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `emoji` TEXT NOT NULL,
    `reason` VARCHAR(191) NOT NULL,
    `enabled` BOOLEAN NOT NULL DEFAULT true,
    `userId` INTEGER NULL,

    UNIQUE INDEX `OutOfOfficeReason_reason_key`(`reason`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `UserHolidaySettings` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `userId` INTEGER NOT NULL,
    `countryCode` TEXT NULL,
    `disabledIds` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `UserHolidaySettings_userId_key`(`userId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `HolidayCache` (
    `id` VARCHAR(191) NOT NULL,
    `countryCode` VARCHAR(191) NOT NULL,
    `calendarId` TEXT NOT NULL,
    `eventId` VARCHAR(191) NOT NULL,
    `name` TEXT NOT NULL,
    `date` DATETIME(3) NOT NULL,
    `year` INTEGER NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `HolidayCache_countryCode_year_idx`(`countryCode`, `year`),
    INDEX `HolidayCache_countryCode_date_idx`(`countryCode`, `date`),
    UNIQUE INDEX `HolidayCache_countryCode_eventId_key`(`countryCode`, `eventId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `PlatformOAuthClient` (
    `id` VARCHAR(191) NOT NULL,
    `name` TEXT NOT NULL,
    `secret` TEXT NOT NULL,
    `permissions` INTEGER NOT NULL,
    `logo` TEXT NULL,
    `redirectUris` JSON NOT NULL,
    `organizationId` INTEGER NOT NULL,
    `bookingRedirectUri` TEXT NULL,
    `bookingCancelRedirectUri` TEXT NULL,
    `bookingRescheduleRedirectUri` TEXT NULL,
    `areEmailsEnabled` BOOLEAN NOT NULL DEFAULT false,
    `areDefaultEventTypesEnabled` BOOLEAN NOT NULL DEFAULT true,
    `areCalendarEventsEnabled` BOOLEAN NOT NULL DEFAULT true,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `PlatformAuthorizationToken` (
    `id` VARCHAR(191) NOT NULL,
    `platformOAuthClientId` VARCHAR(191) NOT NULL,
    `userId` INTEGER NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `PlatformAuthorizationToken_userId_platformOAuthClientId_key`(`userId`, `platformOAuthClientId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `AccessToken` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `secret` VARCHAR(700) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `expiresAt` DATETIME(3) NOT NULL,
    `platformOAuthClientId` VARCHAR(191) NOT NULL,
    `userId` INTEGER NOT NULL,

    UNIQUE INDEX `AccessToken_secret_key`(`secret`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `RefreshToken` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `secret` VARCHAR(700) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `expiresAt` DATETIME(3) NOT NULL,
    `platformOAuthClientId` VARCHAR(191) NOT NULL,
    `userId` INTEGER NOT NULL,

    UNIQUE INDEX `RefreshToken_secret_key`(`secret`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `DSyncData` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `directoryId` VARCHAR(191) NOT NULL,
    `tenant` TEXT NOT NULL,
    `organizationId` INTEGER NULL,

    UNIQUE INDEX `DSyncData_directoryId_key`(`directoryId`),
    UNIQUE INDEX `DSyncData_organizationId_key`(`organizationId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `DSyncTeamGroupMapping` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `organizationId` INTEGER NOT NULL,
    `teamId` INTEGER NOT NULL,
    `directoryId` VARCHAR(191) NOT NULL,
    `groupName` VARCHAR(191) NOT NULL,

    UNIQUE INDEX `DSyncTeamGroupMapping_teamId_groupName_key`(`teamId`, `groupName`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `SecondaryEmail` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `userId` INTEGER NOT NULL,
    `email` VARCHAR(191) NOT NULL,
    `emailVerified` DATETIME(3) NULL,

    INDEX `SecondaryEmail_userId_idx`(`userId`),
    INDEX `SecondaryEmail_email_emailVerified_idx`(`email`, `emailVerified`),
    UNIQUE INDEX `SecondaryEmail_email_key`(`email`),
    UNIQUE INDEX `SecondaryEmail_userId_email_key`(`userId`, `email`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Task` (
    `id` VARCHAR(191) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `scheduledAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `succeededAt` DATETIME(3) NULL,
    `type` VARCHAR(191) NOT NULL,
    `payload` TEXT NOT NULL,
    `attempts` INTEGER NOT NULL DEFAULT 0,
    `maxAttempts` INTEGER NOT NULL DEFAULT 3,
    `lastError` TEXT NULL,
    `lastFailedAttemptAt` DATETIME(3) NULL,
    `referenceUid` VARCHAR(191) NULL,

    UNIQUE INDEX `Task_id_key`(`id`),
    INDEX `Task_succeededAt_idx`(`succeededAt`),
    INDEX `Task_scheduledAt_succeededAt_idx`(`scheduledAt`, `succeededAt`),
    UNIQUE INDEX `Task_referenceUid_type_key`(`referenceUid`, `type`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `ManagedOrganization` (
    `managedOrganizationId` INTEGER NOT NULL,
    `managerOrganizationId` INTEGER NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `ManagedOrganization_managedOrganizationId_key`(`managedOrganizationId`),
    INDEX `ManagedOrganization_managerOrganizationId_idx`(`managerOrganizationId`),
    UNIQUE INDEX `ManagedOrganization_managerOrganizationId_managedOrganizatio_key`(`managerOrganizationId`, `managedOrganizationId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `PlatformBilling` (
    `id` INTEGER NOT NULL,
    `customerId` TEXT NOT NULL,
    `subscriptionId` TEXT NULL,
    `priceId` TEXT NULL,
    `plan` VARCHAR(255) NOT NULL DEFAULT 'none',
    `billingCycleStart` INTEGER NULL,
    `billingCycleEnd` INTEGER NULL,
    `overdue` BOOLEAN NULL DEFAULT false,
    `managerBillingId` INTEGER NULL,

    UNIQUE INDEX `PlatformBilling_id_key`(`id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `AttributeOption` (
    `id` VARCHAR(191) NOT NULL,
    `attributeId` VARCHAR(191) NOT NULL,
    `value` TEXT NOT NULL,
    `slug` TEXT NOT NULL,
    `isGroup` BOOLEAN NOT NULL DEFAULT false,
    `contains` JSON NOT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Attribute` (
    `id` VARCHAR(191) NOT NULL,
    `teamId` INTEGER NOT NULL,
    `type` ENUM('TEXT', 'NUMBER', 'SINGLE_SELECT', 'MULTI_SELECT') NOT NULL,
    `name` TEXT NOT NULL,
    `slug` VARCHAR(191) NOT NULL,
    `enabled` BOOLEAN NOT NULL DEFAULT true,
    `usersCanEditRelation` BOOLEAN NOT NULL DEFAULT false,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `isWeightsEnabled` BOOLEAN NOT NULL DEFAULT false,
    `isLocked` BOOLEAN NOT NULL DEFAULT false,

    INDEX `Attribute_teamId_idx`(`teamId`),
    UNIQUE INDEX `Attribute_teamId_slug_key`(`teamId`, `slug`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `AttributeToUser` (
    `id` VARCHAR(191) NOT NULL,
    `memberId` INTEGER NOT NULL,
    `attributeOptionId` VARCHAR(191) NOT NULL,
    `weight` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `createdById` INTEGER NULL,
    `createdByDSyncId` VARCHAR(191) NULL,
    `updatedAt` DATETIME(3) NULL,
    `updatedById` INTEGER NULL,
    `updatedByDSyncId` VARCHAR(191) NULL,

    UNIQUE INDEX `AttributeToUser_memberId_attributeOptionId_key`(`memberId`, `attributeOptionId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `AssignmentReason` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `bookingId` INTEGER NOT NULL,
    `reasonEnum` ENUM('REASSIGNED', 'RR_REASSIGNED', 'REROUTED', 'SALESFORCE_ASSIGNMENT') NOT NULL,
    `reasonString` TEXT NOT NULL,

    UNIQUE INDEX `AssignmentReason_id_key`(`id`),
    INDEX `AssignmentReason_bookingId_idx`(`bookingId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `DelegationCredential` (
    `id` VARCHAR(191) NOT NULL,
    `workspacePlatformId` INTEGER NOT NULL,
    `serviceAccountKey` JSON NOT NULL,
    `enabled` BOOLEAN NOT NULL DEFAULT false,
    `lastEnabledAt` DATETIME(3) NULL,
    `lastDisabledAt` DATETIME(3) NULL,
    `organizationId` INTEGER NOT NULL,
    `domain` VARCHAR(191) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `DelegationCredential_enabled_idx`(`enabled`),
    UNIQUE INDEX `DelegationCredential_organizationId_domain_key`(`organizationId`, `domain`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `WorkspacePlatform` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `slug` VARCHAR(191) NOT NULL,
    `name` TEXT NOT NULL,
    `description` TEXT NOT NULL,
    `defaultServiceAccountKey` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `enabled` BOOLEAN NOT NULL DEFAULT false,

    UNIQUE INDEX `WorkspacePlatform_slug_key`(`slug`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `EventTypeTranslation` (
    `uid` VARCHAR(191) NOT NULL,
    `eventTypeId` INTEGER NOT NULL,
    `field` ENUM('DESCRIPTION', 'TITLE') NOT NULL,
    `sourceLocale` TEXT NOT NULL,
    `targetLocale` VARCHAR(191) NOT NULL,
    `translatedText` TEXT NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `createdBy` INTEGER NOT NULL,
    `updatedAt` DATETIME(3) NOT NULL,
    `updatedBy` INTEGER NULL,

    INDEX `EventTypeTranslation_eventTypeId_field_targetLocale_idx`(`eventTypeId`, `field`, `targetLocale`),
    UNIQUE INDEX `EventTypeTranslation_eventTypeId_field_targetLocale_key`(`eventTypeId`, `field`, `targetLocale`),
    PRIMARY KEY (`uid`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Watchlist` (
    `id` CHAR(36) NOT NULL,
    `type` ENUM('EMAIL', 'DOMAIN', 'USERNAME') NOT NULL,
    `value` VARCHAR(191) NOT NULL,
    `description` TEXT NULL,
    `isGlobal` BOOLEAN NOT NULL DEFAULT false,
    `organizationId` INTEGER NULL,
    `action` ENUM('REPORT', 'BLOCK', 'ALERT') NOT NULL DEFAULT 'REPORT',
    `source` ENUM('MANUAL', 'FREE_DOMAIN_POLICY', 'SIGNUP') NOT NULL DEFAULT 'MANUAL',
    `lastUpdatedAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `Watchlist_isGlobal_action_organizationId_type_value_idx`(`isGlobal`, `action`, `organizationId`, `type`, `value`),
    UNIQUE INDEX `Watchlist_type_value_organizationId_key`(`type`, `value`, `organizationId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `WatchlistAudit` (
    `id` CHAR(36) NOT NULL,
    `type` ENUM('EMAIL', 'DOMAIN', 'USERNAME') NOT NULL,
    `value` TEXT NOT NULL,
    `description` TEXT NULL,
    `action` ENUM('REPORT', 'BLOCK', 'ALERT') NOT NULL DEFAULT 'REPORT',
    `changedAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `changedByUserId` INTEGER NULL,
    `watchlistId` CHAR(36) NULL,

    INDEX `WatchlistAudit_watchlistId_changedAt_idx`(`watchlistId`, `changedAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `WatchlistEventAudit` (
    `id` CHAR(36) NOT NULL,
    `watchlistId` CHAR(36) NOT NULL,
    `eventTypeId` INTEGER NOT NULL,
    `actionTaken` ENUM('REPORT', 'BLOCK', 'ALERT') NOT NULL,
    `timestamp` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `BookingReport` (
    `id` CHAR(36) NOT NULL,
    `bookingUid` VARCHAR(191) NOT NULL,
    `bookerEmail` VARCHAR(191) NOT NULL,
    `reportedById` INTEGER NULL,
    `organizationId` INTEGER NULL,
    `reason` ENUM('SPAM', 'dont_know_person', 'OTHER') NOT NULL,
    `description` TEXT NULL,
    `cancelled` BOOLEAN NOT NULL DEFAULT false,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `status` ENUM('PENDING', 'DISMISSED', 'BLOCKED') NOT NULL DEFAULT 'PENDING',
    `systemStatus` ENUM('PENDING', 'BLOCKED', 'DISMISSED') NOT NULL DEFAULT 'PENDING',
    `watchlistId` CHAR(36) NULL,
    `globalWatchlistId` CHAR(36) NULL,

    UNIQUE INDEX `BookingReport_bookingUid_key`(`bookingUid`),
    INDEX `BookingReport_bookerEmail_idx`(`bookerEmail`),
    INDEX `BookingReport_reportedById_idx`(`reportedById`),
    INDEX `BookingReport_organizationId_idx`(`organizationId`),
    INDEX `BookingReport_watchlistId_idx`(`watchlistId`),
    INDEX `BookingReport_globalWatchlistId_idx`(`globalWatchlistId`),
    INDEX `BookingReport_systemStatus_idx`(`systemStatus`),
    INDEX `BookingReport_createdAt_idx`(`createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `WrongAssignmentReport` (
    `id` CHAR(36) NOT NULL,
    `bookingUid` VARCHAR(191) NOT NULL,
    `reportedById` INTEGER NULL,
    `correctAssignee` TEXT NULL,
    `additionalNotes` TEXT NOT NULL,
    `teamId` INTEGER NULL,
    `status` ENUM('PENDING', 'REVIEWED', 'RESOLVED', 'DISMISSED') NOT NULL DEFAULT 'PENDING',
    `reviewedById` INTEGER NULL,
    `reviewedAt` DATETIME(3) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `WrongAssignmentReport_bookingUid_key`(`bookingUid`),
    INDEX `WrongAssignmentReport_reportedById_idx`(`reportedById`),
    INDEX `WrongAssignmentReport_teamId_idx`(`teamId`),
    INDEX `WrongAssignmentReport_status_idx`(`status`),
    INDEX `WrongAssignmentReport_reviewedById_idx`(`reviewedById`),
    INDEX `WrongAssignmentReport_createdAt_idx`(`createdAt`),
    INDEX `WrongAssignmentReport_teamId_status_createdAt_idx`(`teamId`, `status`, `createdAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `OrganizationOnboarding` (
    `id` VARCHAR(191) NOT NULL,
    `createdById` INTEGER NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `orgOwnerEmail` VARCHAR(191) NOT NULL,
    `error` TEXT NULL,
    `updatedAt` DATETIME(3) NOT NULL,
    `organizationId` INTEGER NULL,
    `billingPeriod` ENUM('MONTHLY', 'ANNUALLY') NOT NULL,
    `pricePerSeat` DOUBLE NOT NULL,
    `seats` INTEGER NOT NULL,
    `isPlatform` BOOLEAN NOT NULL DEFAULT false,
    `name` TEXT NOT NULL,
    `slug` TEXT NOT NULL,
    `logo` TEXT NULL,
    `bio` TEXT NULL,
    `brandColor` TEXT NULL,
    `bannerUrl` TEXT NULL,
    `isDomainConfigured` BOOLEAN NOT NULL DEFAULT false,
    `stripeCustomerId` VARCHAR(191) NULL,
    `stripeSubscriptionId` TEXT NULL,
    `stripeSubscriptionItemId` TEXT NULL,
    `invitedMembers` JSON NOT NULL,
    `teams` JSON NOT NULL,
    `isComplete` BOOLEAN NOT NULL DEFAULT false,

    UNIQUE INDEX `OrganizationOnboarding_orgOwnerEmail_key`(`orgOwnerEmail`),
    UNIQUE INDEX `OrganizationOnboarding_organizationId_key`(`organizationId`),
    UNIQUE INDEX `OrganizationOnboarding_stripeCustomerId_key`(`stripeCustomerId`),
    INDEX `OrganizationOnboarding_orgOwnerEmail_idx`(`orgOwnerEmail`),
    INDEX `OrganizationOnboarding_stripeCustomerId_idx`(`stripeCustomerId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `InternalNotePreset` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(191) NOT NULL,
    `cancellationReason` TEXT NULL,
    `teamId` INTEGER NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `InternalNotePreset_teamId_idx`(`teamId`),
    UNIQUE INDEX `InternalNotePreset_teamId_name_key`(`teamId`, `name`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `FilterSegment` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` TEXT NOT NULL,
    `tableIdentifier` VARCHAR(191) NOT NULL,
    `scope` ENUM('USER', 'TEAM') NOT NULL,
    `activeFilters` JSON NULL,
    `sorting` JSON NULL,
    `columnVisibility` JSON NULL,
    `columnSizing` JSON NULL,
    `perPage` INTEGER NOT NULL,
    `searchTerm` TEXT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `userId` INTEGER NOT NULL,
    `teamId` INTEGER NULL,

    INDEX `FilterSegment_scope_userId_tableIdentifier_idx`(`scope`, `userId`, `tableIdentifier`),
    INDEX `FilterSegment_scope_teamId_tableIdentifier_idx`(`scope`, `teamId`, `tableIdentifier`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `UserFilterSegmentPreference` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `userId` INTEGER NOT NULL,
    `tableIdentifier` VARCHAR(191) NOT NULL,
    `segmentId` INTEGER NULL,
    `systemSegmentId` TEXT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `UserFilterSegmentPreference_userId_idx`(`userId`),
    INDEX `UserFilterSegmentPreference_segmentId_idx`(`segmentId`),
    UNIQUE INDEX `UserFilterSegmentPreference_userId_tableIdentifier_key`(`userId`, `tableIdentifier`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `BookingInternalNote` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `notePresetId` INTEGER NULL,
    `text` TEXT NULL,
    `bookingId` INTEGER NOT NULL,
    `createdById` INTEGER NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `BookingInternalNote_bookingId_idx`(`bookingId`),
    UNIQUE INDEX `BookingInternalNote_bookingId_notePresetId_key`(`bookingId`, `notePresetId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Role` (
    `id` VARCHAR(191) NOT NULL,
    `name` VARCHAR(191) NOT NULL,
    `color` TEXT NULL,
    `description` TEXT NULL,
    `teamId` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `type` ENUM('SYSTEM', 'CUSTOM') NOT NULL DEFAULT 'CUSTOM',

    INDEX `Role_teamId_idx`(`teamId`),
    UNIQUE INDEX `Role_name_teamId_key`(`name`, `teamId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `RolePermission` (
    `id` VARCHAR(191) NOT NULL,
    `roleId` VARCHAR(191) NOT NULL,
    `resource` VARCHAR(191) NOT NULL,
    `action` VARCHAR(191) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `RolePermission_roleId_idx`(`roleId`),
    INDEX `RolePermission_action_idx`(`action`),
    UNIQUE INDEX `RolePermission_roleId_resource_action_key`(`roleId`, `resource`, `action`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `AuditActor` (
    `id` CHAR(36) NOT NULL,
    `type` ENUM('user', 'guest', 'attendee', 'system', 'app') NOT NULL,
    `userUuid` CHAR(36) NULL,
    `attendeeId` INTEGER NULL,
    `credentialId` INTEGER NULL,
    `email` VARCHAR(191) NULL,
    `phone` VARCHAR(191) NULL,
    `name` TEXT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    INDEX `AuditActor_email_idx`(`email`),
    INDEX `AuditActor_userUuid_idx`(`userUuid`),
    INDEX `AuditActor_attendeeId_idx`(`attendeeId`),
    INDEX `AuditActor_credentialId_idx`(`credentialId`),
    UNIQUE INDEX `AuditActor_userUuid_key`(`userUuid`),
    UNIQUE INDEX `AuditActor_attendeeId_key`(`attendeeId`),
    UNIQUE INDEX `AuditActor_credentialId_key`(`credentialId`),
    UNIQUE INDEX `AuditActor_email_key`(`email`),
    UNIQUE INDEX `AuditActor_phone_key`(`phone`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `BookingAudit` (
    `id` CHAR(36) NOT NULL,
    `bookingUid` VARCHAR(191) NOT NULL,
    `actorId` CHAR(36) NOT NULL,
    `type` ENUM('record_created', 'record_updated', 'record_deleted') NOT NULL,
    `action` ENUM('created', 'cancelled', 'accepted', 'rejected', 'pending', 'awaiting_host', 'rescheduled', 'attendee_added', 'attendee_removed', 'reassignment', 'location_changed', 'no_show_updated', 'reschedule_requested', 'seat_booked', 'seat_rescheduled') NOT NULL,
    `timestamp` DATETIME(3) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `source` ENUM('api_v1', 'api_v2', 'webapp', 'webhook', 'system', 'magic_link', 'unknown') NOT NULL,
    `operationId` VARCHAR(191) NOT NULL,
    `data` JSON NULL,
    `context` JSON NULL,

    INDEX `BookingAudit_actorId_idx`(`actorId`),
    INDEX `BookingAudit_bookingUid_idx`(`bookingUid`),
    INDEX `BookingAudit_timestamp_idx`(`timestamp`),
    INDEX `BookingAudit_operationId_idx`(`operationId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `Agent` (
    `id` VARCHAR(191) NOT NULL,
    `name` TEXT NOT NULL,
    `userId` INTEGER NULL,
    `teamId` INTEGER NULL,
    `providerAgentId` VARCHAR(191) NOT NULL,
    `inboundEventTypeId` INTEGER NULL,
    `outboundEventTypeId` INTEGER NULL,
    `enabled` BOOLEAN NOT NULL DEFAULT true,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `Agent_providerAgentId_key`(`providerAgentId`),
    INDEX `Agent_userId_idx`(`userId`),
    INDEX `Agent_teamId_idx`(`teamId`),
    INDEX `Agent_inboundEventTypeId_idx`(`inboundEventTypeId`),
    INDEX `Agent_outboundEventTypeId_idx`(`outboundEventTypeId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `CalAiPhoneNumber` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `userId` INTEGER NULL,
    `teamId` INTEGER NULL,
    `phoneNumber` VARCHAR(191) NOT NULL,
    `provider` TEXT NOT NULL,
    `providerPhoneNumberId` VARCHAR(191) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `stripeCustomerId` TEXT NULL,
    `stripeSubscriptionId` VARCHAR(191) NULL,
    `subscriptionStatus` ENUM('ACTIVE', 'PAST_DUE', 'CANCELLED', 'INCOMPLETE', 'INCOMPLETE_EXPIRED', 'TRIALING', 'UNPAID') NULL,
    `inboundAgentId` VARCHAR(191) NULL,
    `outboundAgentId` VARCHAR(191) NULL,

    UNIQUE INDEX `CalAiPhoneNumber_phoneNumber_key`(`phoneNumber`),
    UNIQUE INDEX `CalAiPhoneNumber_providerPhoneNumberId_key`(`providerPhoneNumberId`),
    UNIQUE INDEX `CalAiPhoneNumber_stripeSubscriptionId_key`(`stripeSubscriptionId`),
    INDEX `CalAiPhoneNumber_userId_idx`(`userId`),
    INDEX `CalAiPhoneNumber_teamId_idx`(`teamId`),
    INDEX `CalAiPhoneNumber_inboundAgentId_idx`(`inboundAgentId`),
    INDEX `CalAiPhoneNumber_outboundAgentId_idx`(`outboundAgentId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `TeamBilling` (
    `id` VARCHAR(191) NOT NULL,
    `teamId` INTEGER NOT NULL,
    `subscriptionId` VARCHAR(191) NOT NULL,
    `subscriptionItemId` TEXT NOT NULL,
    `customerId` TEXT NOT NULL,
    `status` TEXT NOT NULL,
    `planName` TEXT NOT NULL,
    `subscriptionStart` DATETIME(3) NULL,
    `subscriptionTrialEnd` DATETIME(3) NULL,
    `subscriptionEnd` DATETIME(3) NULL,
    `billingPeriod` ENUM('MONTHLY', 'ANNUALLY') NULL,
    `billingMode` ENUM('SEATS', 'ACTIVE_USERS') NOT NULL DEFAULT 'SEATS',
    `pricePerSeat` INTEGER NULL,
    `paidSeats` INTEGER NULL,
    `highWaterMark` INTEGER NULL,
    `highWaterMarkPeriodStart` DATETIME(3) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `TeamBilling_teamId_key`(`teamId`),
    UNIQUE INDEX `TeamBilling_subscriptionId_key`(`subscriptionId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `OrganizationBilling` (
    `id` VARCHAR(191) NOT NULL,
    `teamId` INTEGER NOT NULL,
    `subscriptionId` VARCHAR(191) NOT NULL,
    `subscriptionItemId` TEXT NOT NULL,
    `customerId` TEXT NOT NULL,
    `status` TEXT NOT NULL,
    `planName` TEXT NOT NULL,
    `subscriptionStart` DATETIME(3) NULL,
    `subscriptionTrialEnd` DATETIME(3) NULL,
    `subscriptionEnd` DATETIME(3) NULL,
    `billingPeriod` ENUM('MONTHLY', 'ANNUALLY') NULL,
    `billingMode` ENUM('SEATS', 'ACTIVE_USERS') NOT NULL DEFAULT 'SEATS',
    `pricePerSeat` INTEGER NULL,
    `paidSeats` INTEGER NULL,
    `highWaterMark` INTEGER NULL,
    `highWaterMarkPeriodStart` DATETIME(3) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `OrganizationBilling_teamId_key`(`teamId`),
    UNIQUE INDEX `OrganizationBilling_subscriptionId_key`(`subscriptionId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `SeatChangeLog` (
    `id` VARCHAR(191) NOT NULL,
    `teamId` INTEGER NOT NULL,
    `changeType` ENUM('ADDITION', 'REMOVAL') NOT NULL,
    `seatCount` INTEGER NOT NULL,
    `userId` INTEGER NULL,
    `triggeredBy` INTEGER NULL,
    `changeDate` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `monthKey` VARCHAR(191) NOT NULL,
    `operationId` VARCHAR(191) NULL,
    `processedInProrationId` VARCHAR(191) NULL,
    `metadata` JSON NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `teamBillingId` VARCHAR(191) NULL,
    `organizationBillingId` VARCHAR(191) NULL,

    INDEX `SeatChangeLog_teamId_monthKey_idx`(`teamId`, `monthKey`),
    INDEX `SeatChangeLog_teamId_processedInProrationId_idx`(`teamId`, `processedInProrationId`),
    INDEX `SeatChangeLog_monthKey_idx`(`monthKey`),
    UNIQUE INDEX `SeatChangeLog_teamId_operationId_key`(`teamId`, `operationId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `MonthlyProration` (
    `id` VARCHAR(191) NOT NULL,
    `teamId` INTEGER NOT NULL,
    `monthKey` VARCHAR(191) NOT NULL,
    `periodStart` DATETIME(3) NOT NULL,
    `periodEnd` DATETIME(3) NOT NULL,
    `seatsAtStart` INTEGER NOT NULL,
    `seatsAdded` INTEGER NOT NULL,
    `seatsRemoved` INTEGER NOT NULL,
    `netSeatIncrease` INTEGER NOT NULL,
    `seatsAtEnd` INTEGER NOT NULL,
    `subscriptionId` TEXT NOT NULL,
    `subscriptionItemId` TEXT NOT NULL,
    `customerId` TEXT NOT NULL,
    `subscriptionStart` DATETIME(3) NOT NULL,
    `subscriptionEnd` DATETIME(3) NOT NULL,
    `remainingDays` INTEGER NOT NULL,
    `pricePerSeat` INTEGER NOT NULL,
    `proratedAmount` INTEGER NOT NULL,
    `invoiceItemId` TEXT NULL,
    `invoiceId` TEXT NULL,
    `invoiceUrl` TEXT NULL,
    `status` ENUM('PENDING', 'INVOICE_CREATED', 'CHARGED', 'FAILED', 'CANCELLED') NOT NULL DEFAULT 'PENDING',
    `chargedAt` DATETIME(3) NULL,
    `failedAt` DATETIME(3) NULL,
    `failureReason` TEXT NULL,
    `retryCount` INTEGER NOT NULL DEFAULT 0,
    `metadata` JSON NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `teamBillingId` VARCHAR(191) NULL,
    `organizationBillingId` VARCHAR(191) NULL,

    INDEX `MonthlyProration_monthKey_status_idx`(`monthKey`, `status`),
    INDEX `MonthlyProration_status_idx`(`status`),
    INDEX `MonthlyProration_teamId_idx`(`teamId`),
    UNIQUE INDEX `MonthlyProration_teamId_monthKey_key`(`teamId`, `monthKey`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `CalendarCacheEvent` (
    `id` VARCHAR(191) NOT NULL,
    `selectedCalendarId` VARCHAR(191) NOT NULL,
    `externalId` VARCHAR(512) NOT NULL,
    `externalEtag` TEXT NOT NULL,
    `iCalUID` VARCHAR(512) NULL,
    `iCalSequence` INTEGER NOT NULL DEFAULT 0,
    `summary` TEXT NULL,
    `description` TEXT NULL,
    `location` TEXT NULL,
    `start` DATETIME(3) NOT NULL,
    `end` DATETIME(3) NOT NULL,
    `isAllDay` BOOLEAN NOT NULL DEFAULT false,
    `timeZone` TEXT NULL,
    `status` ENUM('confirmed', 'tentative', 'cancelled') NOT NULL DEFAULT 'confirmed',
    `recurringEventId` TEXT NULL,
    `originalStartTime` DATETIME(3) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,
    `externalCreatedAt` DATETIME(3) NULL,
    `externalUpdatedAt` DATETIME(3) NULL,

    INDEX `CalendarCacheEvent_start_end_status_idx`(`start`, `end`, `status`),
    INDEX `CalendarCacheEvent_selectedCalendarId_iCalUID_idx`(`selectedCalendarId`, `iCalUID`),
    UNIQUE INDEX `CalendarCacheEvent_selectedCalendarId_externalId_key`(`selectedCalendarId`, `externalId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `IntegrationAttributeSync` (
    `id` VARCHAR(191) NOT NULL,
    `organizationId` INTEGER NOT NULL,
    `name` TEXT NOT NULL,
    `integration` TEXT NOT NULL,
    `credentialId` INTEGER NULL,
    `enabled` BOOLEAN NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `IntegrationAttributeSync_organizationId_idx`(`organizationId`),
    INDEX `IntegrationAttributeSync_credentialId_idx`(`credentialId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `AttributeSyncRule` (
    `id` VARCHAR(191) NOT NULL,
    `integrationAttributeSyncId` VARCHAR(191) NOT NULL,
    `rule` JSON NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    UNIQUE INDEX `AttributeSyncRule_integrationAttributeSyncId_key`(`integrationAttributeSyncId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `AttributeSyncFieldMapping` (
    `id` VARCHAR(191) NOT NULL,
    `integrationFieldName` TEXT NOT NULL,
    `attributeId` VARCHAR(191) NOT NULL,
    `enabled` BOOLEAN NOT NULL,
    `integrationAttributeSyncId` VARCHAR(191) NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `AttributeSyncFieldMapping_integrationAttributeSyncId_idx`(`integrationAttributeSyncId`),
    UNIQUE INDEX `AttributeSyncFieldMapping_integrationAttributeSyncId_attribu_key`(`integrationAttributeSyncId`, `attributeId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `_user_eventtype` (
    `A` INTEGER NOT NULL,
    `B` INTEGER NOT NULL,

    UNIQUE INDEX `_user_eventtype_AB_unique`(`A`, `B`),
    INDEX `_user_eventtype_B_index`(`B`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `_PlatformOAuthClientToUser` (
    `A` VARCHAR(191) NOT NULL,
    `B` INTEGER NOT NULL,

    UNIQUE INDEX `_PlatformOAuthClientToUser_AB_unique`(`A`, `B`),
    INDEX `_PlatformOAuthClientToUser_B_index`(`B`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `Host` ADD CONSTRAINT `Host_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Host` ADD CONSTRAINT `Host_eventTypeId_fkey` FOREIGN KEY (`eventTypeId`) REFERENCES `EventType`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Host` ADD CONSTRAINT `Host_scheduleId_fkey` FOREIGN KEY (`scheduleId`) REFERENCES `Schedule`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Host` ADD CONSTRAINT `Host_groupId_fkey` FOREIGN KEY (`groupId`) REFERENCES `HostGroup`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Host` ADD CONSTRAINT `Host_memberId_fkey` FOREIGN KEY (`memberId`) REFERENCES `Membership`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `HostGroup` ADD CONSTRAINT `HostGroup_eventTypeId_fkey` FOREIGN KEY (`eventTypeId`) REFERENCES `EventType`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `HostLocation` ADD CONSTRAINT `HostLocation_userId_eventTypeId_fkey` FOREIGN KEY (`userId`, `eventTypeId`) REFERENCES `Host`(`userId`, `eventTypeId`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `HostLocation` ADD CONSTRAINT `HostLocation_credentialId_fkey` FOREIGN KEY (`credentialId`) REFERENCES `Credential`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `CalVideoSettings` ADD CONSTRAINT `CalVideoSettings_eventTypeId_fkey` FOREIGN KEY (`eventTypeId`) REFERENCES `EventType`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `EventType` ADD CONSTRAINT `EventType_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `EventType` ADD CONSTRAINT `EventType_profileId_fkey` FOREIGN KEY (`profileId`) REFERENCES `Profile`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `EventType` ADD CONSTRAINT `EventType_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `EventType` ADD CONSTRAINT `EventType_parentId_fkey` FOREIGN KEY (`parentId`) REFERENCES `EventType`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `EventType` ADD CONSTRAINT `EventType_scheduleId_fkey` FOREIGN KEY (`scheduleId`) REFERENCES `Schedule`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `EventType` ADD CONSTRAINT `EventType_instantMeetingScheduleId_fkey` FOREIGN KEY (`instantMeetingScheduleId`) REFERENCES `Schedule`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `EventType` ADD CONSTRAINT `EventType_secondaryEmailId_fkey` FOREIGN KEY (`secondaryEmailId`) REFERENCES `SecondaryEmail`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `EventType` ADD CONSTRAINT `EventType_restrictionScheduleId_fkey` FOREIGN KEY (`restrictionScheduleId`) REFERENCES `Schedule`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Credential` ADD CONSTRAINT `Credential_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Credential` ADD CONSTRAINT `Credential_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Credential` ADD CONSTRAINT `Credential_appId_fkey` FOREIGN KEY (`appId`) REFERENCES `App`(`slug`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Credential` ADD CONSTRAINT `Credential_delegationCredentialId_fkey` FOREIGN KEY (`delegationCredentialId`) REFERENCES `DelegationCredential`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `DestinationCalendar` ADD CONSTRAINT `DestinationCalendar_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `DestinationCalendar` ADD CONSTRAINT `DestinationCalendar_eventTypeId_fkey` FOREIGN KEY (`eventTypeId`) REFERENCES `EventType`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `DestinationCalendar` ADD CONSTRAINT `DestinationCalendar_credentialId_fkey` FOREIGN KEY (`credentialId`) REFERENCES `Credential`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `DestinationCalendar` ADD CONSTRAINT `DestinationCalendar_delegationCredentialId_fkey` FOREIGN KEY (`delegationCredentialId`) REFERENCES `DelegationCredential`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `UserPassword` ADD CONSTRAINT `UserPassword_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `TravelSchedule` ADD CONSTRAINT `TravelSchedule_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `users` ADD CONSTRAINT `users_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `Team`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `users` ADD CONSTRAINT `users_movedToProfileId_fkey` FOREIGN KEY (`movedToProfileId`) REFERENCES `Profile`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `NotificationsSubscriptions` ADD CONSTRAINT `NotificationsSubscriptions_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Profile` ADD CONSTRAINT `Profile_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Profile` ADD CONSTRAINT `Profile_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Team` ADD CONSTRAINT `Team_parentId_fkey` FOREIGN KEY (`parentId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Team` ADD CONSTRAINT `Team_createdByOAuthClientId_fkey` FOREIGN KEY (`createdByOAuthClientId`) REFERENCES `PlatformOAuthClient`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `CreditBalance` ADD CONSTRAINT `CreditBalance_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `CreditBalance` ADD CONSTRAINT `CreditBalance_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `CreditPurchaseLog` ADD CONSTRAINT `CreditPurchaseLog_creditBalanceId_fkey` FOREIGN KEY (`creditBalanceId`) REFERENCES `CreditBalance`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `CreditExpenseLog` ADD CONSTRAINT `CreditExpenseLog_creditBalanceId_fkey` FOREIGN KEY (`creditBalanceId`) REFERENCES `CreditBalance`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `CreditExpenseLog` ADD CONSTRAINT `CreditExpenseLog_bookingUid_fkey` FOREIGN KEY (`bookingUid`) REFERENCES `Booking`(`uid`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `OrganizationSettings` ADD CONSTRAINT `OrganizationSettings_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Membership` ADD CONSTRAINT `Membership_customRoleId_fkey` FOREIGN KEY (`customRoleId`) REFERENCES `Role`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Membership` ADD CONSTRAINT `Membership_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Membership` ADD CONSTRAINT `Membership_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `VerificationToken` ADD CONSTRAINT `VerificationToken_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `VerificationToken` ADD CONSTRAINT `VerificationToken_secondaryEmailId_fkey` FOREIGN KEY (`secondaryEmailId`) REFERENCES `SecondaryEmail`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `InstantMeetingToken` ADD CONSTRAINT `InstantMeetingToken_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `InstantMeetingToken` ADD CONSTRAINT `InstantMeetingToken_bookingId_fkey` FOREIGN KEY (`bookingId`) REFERENCES `Booking`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `BookingReference` ADD CONSTRAINT `BookingReference_bookingId_fkey` FOREIGN KEY (`bookingId`) REFERENCES `Booking`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `BookingReference` ADD CONSTRAINT `BookingReference_credentialId_fkey` FOREIGN KEY (`credentialId`) REFERENCES `Credential`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `BookingReference` ADD CONSTRAINT `BookingReference_delegationCredentialId_fkey` FOREIGN KEY (`delegationCredentialId`) REFERENCES `DelegationCredential`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Attendee` ADD CONSTRAINT `Attendee_bookingId_fkey` FOREIGN KEY (`bookingId`) REFERENCES `Booking`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Booking` ADD CONSTRAINT `Booking_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Booking` ADD CONSTRAINT `Booking_eventTypeId_fkey` FOREIGN KEY (`eventTypeId`) REFERENCES `EventType`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Booking` ADD CONSTRAINT `Booking_destinationCalendarId_fkey` FOREIGN KEY (`destinationCalendarId`) REFERENCES `DestinationCalendar`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Booking` ADD CONSTRAINT `Booking_reassignById_fkey` FOREIGN KEY (`reassignById`) REFERENCES `users`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Tracking` ADD CONSTRAINT `Tracking_bookingId_fkey` FOREIGN KEY (`bookingId`) REFERENCES `Booking`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Schedule` ADD CONSTRAINT `Schedule_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Availability` ADD CONSTRAINT `Availability_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Availability` ADD CONSTRAINT `Availability_eventTypeId_fkey` FOREIGN KEY (`eventTypeId`) REFERENCES `EventType`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Availability` ADD CONSTRAINT `Availability_scheduleId_fkey` FOREIGN KEY (`scheduleId`) REFERENCES `Schedule`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `SelectedCalendar` ADD CONSTRAINT `SelectedCalendar_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `SelectedCalendar` ADD CONSTRAINT `SelectedCalendar_credentialId_fkey` FOREIGN KEY (`credentialId`) REFERENCES `Credential`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `SelectedCalendar` ADD CONSTRAINT `SelectedCalendar_delegationCredentialId_fkey` FOREIGN KEY (`delegationCredentialId`) REFERENCES `DelegationCredential`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `SelectedCalendar` ADD CONSTRAINT `SelectedCalendar_eventTypeId_fkey` FOREIGN KEY (`eventTypeId`) REFERENCES `EventType`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `EventTypeCustomInput` ADD CONSTRAINT `EventTypeCustomInput_eventTypeId_fkey` FOREIGN KEY (`eventTypeId`) REFERENCES `EventType`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Payment` ADD CONSTRAINT `Payment_appId_fkey` FOREIGN KEY (`appId`) REFERENCES `App`(`slug`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Payment` ADD CONSTRAINT `Payment_bookingId_fkey` FOREIGN KEY (`bookingId`) REFERENCES `Booking`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Webhook` ADD CONSTRAINT `Webhook_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Webhook` ADD CONSTRAINT `Webhook_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Webhook` ADD CONSTRAINT `Webhook_eventTypeId_fkey` FOREIGN KEY (`eventTypeId`) REFERENCES `EventType`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Webhook` ADD CONSTRAINT `Webhook_platformOAuthClientId_fkey` FOREIGN KEY (`platformOAuthClientId`) REFERENCES `PlatformOAuthClient`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Webhook` ADD CONSTRAINT `Webhook_appId_fkey` FOREIGN KEY (`appId`) REFERENCES `App`(`slug`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ApiKey` ADD CONSTRAINT `ApiKey_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ApiKey` ADD CONSTRAINT `ApiKey_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ApiKey` ADD CONSTRAINT `ApiKey_appId_fkey` FOREIGN KEY (`appId`) REFERENCES `App`(`slug`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `RateLimit` ADD CONSTRAINT `RateLimit_apiKeyId_fkey` FOREIGN KEY (`apiKeyId`) REFERENCES `ApiKey`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `HashedLink` ADD CONSTRAINT `HashedLink_eventTypeId_fkey` FOREIGN KEY (`eventTypeId`) REFERENCES `EventType`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Account` ADD CONSTRAINT `Account_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Session` ADD CONSTRAINT `Session_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Feedback` ADD CONSTRAINT `Feedback_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `WebhookScheduledTriggers` ADD CONSTRAINT `WebhookScheduledTriggers_webhookId_fkey` FOREIGN KEY (`webhookId`) REFERENCES `Webhook`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `WebhookScheduledTriggers` ADD CONSTRAINT `WebhookScheduledTriggers_bookingId_fkey` FOREIGN KEY (`bookingId`) REFERENCES `Booking`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `BookingSeat` ADD CONSTRAINT `BookingSeat_bookingId_fkey` FOREIGN KEY (`bookingId`) REFERENCES `Booking`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `BookingSeat` ADD CONSTRAINT `BookingSeat_attendeeId_fkey` FOREIGN KEY (`attendeeId`) REFERENCES `Attendee`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `VerifiedNumber` ADD CONSTRAINT `VerifiedNumber_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `VerifiedNumber` ADD CONSTRAINT `VerifiedNumber_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `VerifiedEmail` ADD CONSTRAINT `VerifiedEmail_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `VerifiedEmail` ADD CONSTRAINT `VerifiedEmail_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `UserFeatures` ADD CONSTRAINT `UserFeatures_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `UserFeatures` ADD CONSTRAINT `UserFeatures_featureId_fkey` FOREIGN KEY (`featureId`) REFERENCES `Feature`(`slug`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `TeamFeatures` ADD CONSTRAINT `TeamFeatures_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `TeamFeatures` ADD CONSTRAINT `TeamFeatures_featureId_fkey` FOREIGN KEY (`featureId`) REFERENCES `Feature`(`slug`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `OAuthClient` ADD CONSTRAINT `OAuthClient_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AccessCode` ADD CONSTRAINT `AccessCode_clientId_fkey` FOREIGN KEY (`clientId`) REFERENCES `OAuthClient`(`clientId`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AccessCode` ADD CONSTRAINT `AccessCode_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AccessCode` ADD CONSTRAINT `AccessCode_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `CalendarCache` ADD CONSTRAINT `CalendarCache_credentialId_fkey` FOREIGN KEY (`credentialId`) REFERENCES `Credential`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `OutOfOfficeEntry` ADD CONSTRAINT `OutOfOfficeEntry_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `OutOfOfficeEntry` ADD CONSTRAINT `OutOfOfficeEntry_toUserId_fkey` FOREIGN KEY (`toUserId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `OutOfOfficeEntry` ADD CONSTRAINT `OutOfOfficeEntry_reasonId_fkey` FOREIGN KEY (`reasonId`) REFERENCES `OutOfOfficeReason`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `OutOfOfficeReason` ADD CONSTRAINT `OutOfOfficeReason_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `UserHolidaySettings` ADD CONSTRAINT `UserHolidaySettings_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `PlatformOAuthClient` ADD CONSTRAINT `PlatformOAuthClient_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `PlatformAuthorizationToken` ADD CONSTRAINT `PlatformAuthorizationToken_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `PlatformAuthorizationToken` ADD CONSTRAINT `PlatformAuthorizationToken_platformOAuthClientId_fkey` FOREIGN KEY (`platformOAuthClientId`) REFERENCES `PlatformOAuthClient`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AccessToken` ADD CONSTRAINT `AccessToken_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AccessToken` ADD CONSTRAINT `AccessToken_platformOAuthClientId_fkey` FOREIGN KEY (`platformOAuthClientId`) REFERENCES `PlatformOAuthClient`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `RefreshToken` ADD CONSTRAINT `RefreshToken_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `RefreshToken` ADD CONSTRAINT `RefreshToken_platformOAuthClientId_fkey` FOREIGN KEY (`platformOAuthClientId`) REFERENCES `PlatformOAuthClient`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `DSyncData` ADD CONSTRAINT `DSyncData_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `OrganizationSettings`(`organizationId`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `DSyncTeamGroupMapping` ADD CONSTRAINT `DSyncTeamGroupMapping_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `DSyncTeamGroupMapping` ADD CONSTRAINT `DSyncTeamGroupMapping_directoryId_fkey` FOREIGN KEY (`directoryId`) REFERENCES `DSyncData`(`directoryId`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `SecondaryEmail` ADD CONSTRAINT `SecondaryEmail_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ManagedOrganization` ADD CONSTRAINT `ManagedOrganization_managedOrganizationId_fkey` FOREIGN KEY (`managedOrganizationId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `ManagedOrganization` ADD CONSTRAINT `ManagedOrganization_managerOrganizationId_fkey` FOREIGN KEY (`managerOrganizationId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `PlatformBilling` ADD CONSTRAINT `PlatformBilling_managerBillingId_fkey` FOREIGN KEY (`managerBillingId`) REFERENCES `PlatformBilling`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `PlatformBilling` ADD CONSTRAINT `PlatformBilling_id_fkey` FOREIGN KEY (`id`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AttributeOption` ADD CONSTRAINT `AttributeOption_attributeId_fkey` FOREIGN KEY (`attributeId`) REFERENCES `Attribute`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Attribute` ADD CONSTRAINT `Attribute_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AttributeToUser` ADD CONSTRAINT `AttributeToUser_memberId_fkey` FOREIGN KEY (`memberId`) REFERENCES `Membership`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AttributeToUser` ADD CONSTRAINT `AttributeToUser_attributeOptionId_fkey` FOREIGN KEY (`attributeOptionId`) REFERENCES `AttributeOption`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AttributeToUser` ADD CONSTRAINT `AttributeToUser_createdById_fkey` FOREIGN KEY (`createdById`) REFERENCES `users`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AttributeToUser` ADD CONSTRAINT `AttributeToUser_createdByDSyncId_fkey` FOREIGN KEY (`createdByDSyncId`) REFERENCES `DSyncData`(`directoryId`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AttributeToUser` ADD CONSTRAINT `AttributeToUser_updatedById_fkey` FOREIGN KEY (`updatedById`) REFERENCES `users`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AttributeToUser` ADD CONSTRAINT `AttributeToUser_updatedByDSyncId_fkey` FOREIGN KEY (`updatedByDSyncId`) REFERENCES `DSyncData`(`directoryId`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AssignmentReason` ADD CONSTRAINT `AssignmentReason_bookingId_fkey` FOREIGN KEY (`bookingId`) REFERENCES `Booking`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `DelegationCredential` ADD CONSTRAINT `DelegationCredential_workspacePlatformId_fkey` FOREIGN KEY (`workspacePlatformId`) REFERENCES `WorkspacePlatform`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `DelegationCredential` ADD CONSTRAINT `DelegationCredential_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `EventTypeTranslation` ADD CONSTRAINT `EventTypeTranslation_eventTypeId_fkey` FOREIGN KEY (`eventTypeId`) REFERENCES `EventType`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `EventTypeTranslation` ADD CONSTRAINT `EventTypeTranslation_createdBy_fkey` FOREIGN KEY (`createdBy`) REFERENCES `users`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `EventTypeTranslation` ADD CONSTRAINT `EventTypeTranslation_updatedBy_fkey` FOREIGN KEY (`updatedBy`) REFERENCES `users`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `WatchlistAudit` ADD CONSTRAINT `WatchlistAudit_watchlistId_fkey` FOREIGN KEY (`watchlistId`) REFERENCES `Watchlist`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `BookingReport` ADD CONSTRAINT `BookingReport_bookingUid_fkey` FOREIGN KEY (`bookingUid`) REFERENCES `Booking`(`uid`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `BookingReport` ADD CONSTRAINT `BookingReport_reportedById_fkey` FOREIGN KEY (`reportedById`) REFERENCES `users`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `BookingReport` ADD CONSTRAINT `BookingReport_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `BookingReport` ADD CONSTRAINT `BookingReport_watchlistId_fkey` FOREIGN KEY (`watchlistId`) REFERENCES `Watchlist`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `BookingReport` ADD CONSTRAINT `BookingReport_globalWatchlistId_fkey` FOREIGN KEY (`globalWatchlistId`) REFERENCES `Watchlist`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `WrongAssignmentReport` ADD CONSTRAINT `WrongAssignmentReport_bookingUid_fkey` FOREIGN KEY (`bookingUid`) REFERENCES `Booking`(`uid`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `WrongAssignmentReport` ADD CONSTRAINT `WrongAssignmentReport_reportedById_fkey` FOREIGN KEY (`reportedById`) REFERENCES `users`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `WrongAssignmentReport` ADD CONSTRAINT `WrongAssignmentReport_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `WrongAssignmentReport` ADD CONSTRAINT `WrongAssignmentReport_reviewedById_fkey` FOREIGN KEY (`reviewedById`) REFERENCES `users`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `OrganizationOnboarding` ADD CONSTRAINT `OrganizationOnboarding_createdById_fkey` FOREIGN KEY (`createdById`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `OrganizationOnboarding` ADD CONSTRAINT `OrganizationOnboarding_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `InternalNotePreset` ADD CONSTRAINT `InternalNotePreset_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `FilterSegment` ADD CONSTRAINT `FilterSegment_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `FilterSegment` ADD CONSTRAINT `FilterSegment_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `UserFilterSegmentPreference` ADD CONSTRAINT `UserFilterSegmentPreference_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `UserFilterSegmentPreference` ADD CONSTRAINT `UserFilterSegmentPreference_segmentId_fkey` FOREIGN KEY (`segmentId`) REFERENCES `FilterSegment`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `BookingInternalNote` ADD CONSTRAINT `BookingInternalNote_notePresetId_fkey` FOREIGN KEY (`notePresetId`) REFERENCES `InternalNotePreset`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `BookingInternalNote` ADD CONSTRAINT `BookingInternalNote_bookingId_fkey` FOREIGN KEY (`bookingId`) REFERENCES `Booking`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `BookingInternalNote` ADD CONSTRAINT `BookingInternalNote_createdById_fkey` FOREIGN KEY (`createdById`) REFERENCES `users`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Role` ADD CONSTRAINT `Role_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `RolePermission` ADD CONSTRAINT `RolePermission_roleId_fkey` FOREIGN KEY (`roleId`) REFERENCES `Role`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `BookingAudit` ADD CONSTRAINT `BookingAudit_actorId_fkey` FOREIGN KEY (`actorId`) REFERENCES `AuditActor`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Agent` ADD CONSTRAINT `Agent_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `Agent` ADD CONSTRAINT `Agent_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `CalAiPhoneNumber` ADD CONSTRAINT `CalAiPhoneNumber_userId_fkey` FOREIGN KEY (`userId`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `CalAiPhoneNumber` ADD CONSTRAINT `CalAiPhoneNumber_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `CalAiPhoneNumber` ADD CONSTRAINT `CalAiPhoneNumber_inboundAgentId_fkey` FOREIGN KEY (`inboundAgentId`) REFERENCES `Agent`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `CalAiPhoneNumber` ADD CONSTRAINT `CalAiPhoneNumber_outboundAgentId_fkey` FOREIGN KEY (`outboundAgentId`) REFERENCES `Agent`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `TeamBilling` ADD CONSTRAINT `TeamBilling_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `OrganizationBilling` ADD CONSTRAINT `OrganizationBilling_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `SeatChangeLog` ADD CONSTRAINT `SeatChangeLog_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `SeatChangeLog` ADD CONSTRAINT `SeatChangeLog_processedInProrationId_fkey` FOREIGN KEY (`processedInProrationId`) REFERENCES `MonthlyProration`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `SeatChangeLog` ADD CONSTRAINT `SeatChangeLog_teamBillingId_fkey` FOREIGN KEY (`teamBillingId`) REFERENCES `TeamBilling`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `SeatChangeLog` ADD CONSTRAINT `SeatChangeLog_organizationBillingId_fkey` FOREIGN KEY (`organizationBillingId`) REFERENCES `OrganizationBilling`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `MonthlyProration` ADD CONSTRAINT `MonthlyProration_teamId_fkey` FOREIGN KEY (`teamId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `MonthlyProration` ADD CONSTRAINT `MonthlyProration_teamBillingId_fkey` FOREIGN KEY (`teamBillingId`) REFERENCES `TeamBilling`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `MonthlyProration` ADD CONSTRAINT `MonthlyProration_organizationBillingId_fkey` FOREIGN KEY (`organizationBillingId`) REFERENCES `OrganizationBilling`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `CalendarCacheEvent` ADD CONSTRAINT `CalendarCacheEvent_selectedCalendarId_fkey` FOREIGN KEY (`selectedCalendarId`) REFERENCES `SelectedCalendar`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `IntegrationAttributeSync` ADD CONSTRAINT `IntegrationAttributeSync_organizationId_fkey` FOREIGN KEY (`organizationId`) REFERENCES `Team`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `IntegrationAttributeSync` ADD CONSTRAINT `IntegrationAttributeSync_credentialId_fkey` FOREIGN KEY (`credentialId`) REFERENCES `Credential`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AttributeSyncRule` ADD CONSTRAINT `AttributeSyncRule_integrationAttributeSyncId_fkey` FOREIGN KEY (`integrationAttributeSyncId`) REFERENCES `IntegrationAttributeSync`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AttributeSyncFieldMapping` ADD CONSTRAINT `AttributeSyncFieldMapping_attributeId_fkey` FOREIGN KEY (`attributeId`) REFERENCES `Attribute`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AttributeSyncFieldMapping` ADD CONSTRAINT `AttributeSyncFieldMapping_integrationAttributeSyncId_fkey` FOREIGN KEY (`integrationAttributeSyncId`) REFERENCES `IntegrationAttributeSync`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `_user_eventtype` ADD CONSTRAINT `_user_eventtype_A_fkey` FOREIGN KEY (`A`) REFERENCES `EventType`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `_user_eventtype` ADD CONSTRAINT `_user_eventtype_B_fkey` FOREIGN KEY (`B`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `_PlatformOAuthClientToUser` ADD CONSTRAINT `_PlatformOAuthClientToUser_A_fkey` FOREIGN KEY (`A`) REFERENCES `PlatformOAuthClient`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `_PlatformOAuthClientToUser` ADD CONSTRAINT `_PlatformOAuthClientToUser_B_fkey` FOREIGN KEY (`B`) REFERENCES `users`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;
