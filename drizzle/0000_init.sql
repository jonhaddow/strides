CREATE TABLE `strides_run` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`day` text NOT NULL,
	`route` text NOT NULL,
	`metres` integer NOT NULL,
	`seconds` integer NOT NULL,
	`climb` integer DEFAULT 0 NOT NULL,
	`surface` text NOT NULL,
	`created_at` text NOT NULL
);
--> statement-breakpoint
CREATE INDEX `strides_run_day_idx` ON `strides_run` (`day`);--> statement-breakpoint
CREATE TABLE `strides_session` (
	`id` text PRIMARY KEY NOT NULL,
	`user_id` integer NOT NULL,
	`expires_at` text NOT NULL,
	FOREIGN KEY (`user_id`) REFERENCES `strides_user`(`id`) ON UPDATE no action ON DELETE cascade
);
--> statement-breakpoint
CREATE INDEX `strides_session_user_idx` ON `strides_session` (`user_id`);--> statement-breakpoint
CREATE TABLE `strides_user` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`email` text NOT NULL,
	`name` text NOT NULL
);
--> statement-breakpoint
CREATE UNIQUE INDEX `strides_user_email_unique` ON `strides_user` (`email`);