CREATE TABLE "anaplan_automation_logs" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"company_id" varchar NOT NULL,
	"status" varchar(50) NOT NULL,
	"trigger_type" varchar(50) NOT NULL,
	"triggered_by" varchar,
	"files_downloaded" integer DEFAULT 0,
	"files_processed" integer DEFAULT 0,
	"files_failed" integer DEFAULT 0,
	"new_versions_created" integer DEFAULT 0,
	"archived_versions" integer DEFAULT 0,
	"error_message" text,
	"details" jsonb,
	"started_at" timestamp NOT NULL,
	"completed_at" timestamp,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "azure_blob_file_registry" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"connector_id" varchar NOT NULL,
	"blob_name" text NOT NULL,
	"etag" varchar(256),
	"last_modified" timestamp,
	"ingested_at" timestamp DEFAULT now() NOT NULL,
	"document_id" varchar,
	"job_id" varchar,
	"status" varchar(20) DEFAULT 'success' NOT NULL
);
--> statement-breakpoint
CREATE TABLE "board_data_sources" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"board_id" varchar NOT NULL,
	"source_type" varchar(50) NOT NULL,
	"enabled" integer DEFAULT 1 NOT NULL,
	"result_limit" integer DEFAULT 10,
	"timeout_seconds" integer DEFAULT 30,
	"position" integer DEFAULT 0 NOT NULL,
	"config" jsonb,
	"manage_url" text,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "board_documents" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"board_id" varchar NOT NULL,
	"document_id" varchar NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "board_templates" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"slug" varchar(100) NOT NULL,
	"name" text NOT NULL,
	"description" text NOT NULL,
	"default_config" jsonb,
	"created_at" timestamp DEFAULT now() NOT NULL,
	CONSTRAINT "board_templates_slug_unique" UNIQUE("slug")
);
--> statement-breakpoint
CREATE TABLE "board_threads" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"board_id" varchar NOT NULL,
	"chat_id" varchar NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "boards" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" varchar NOT NULL,
	"template_id" varchar,
	"title" text NOT NULL,
	"description" text,
	"analysis_template" varchar(50),
	"settings" jsonb,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "chat_documents" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"chat_id" varchar NOT NULL,
	"document_id" varchar NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "chat_sources" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"chat_id" varchar NOT NULL,
	"source_id" varchar NOT NULL,
	"enabled" integer DEFAULT 1 NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "chats" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" varchar NOT NULL,
	"title" text NOT NULL,
	"preview" text,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "companies" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"name" text NOT NULL,
	"slug" varchar(100) NOT NULL,
	"description" text,
	"created_at" timestamp DEFAULT now() NOT NULL,
	CONSTRAINT "companies_slug_unique" UNIQUE("slug")
);
--> statement-breakpoint
CREATE TABLE "company_memberships" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" varchar NOT NULL,
	"company_id" varchar NOT NULL,
	"role" varchar(20) DEFAULT 'member' NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cube_business_terms" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cube_id" varchar NOT NULL,
	"term_name" text NOT NULL,
	"term_aliases" text[],
	"definition" text NOT NULL,
	"sql_filter" text,
	"required_columns" text[],
	"category" varchar(50) DEFAULT 'general',
	"priority" integer DEFAULT 0,
	"is_active" integer DEFAULT 1 NOT NULL,
	"is_seeded" integer DEFAULT 0 NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cube_calculation_rules" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cube_id" varchar NOT NULL,
	"calculation_name" text NOT NULL,
	"calculation_aliases" text[],
	"description" text NOT NULL,
	"formula" text NOT NULL,
	"sql_template" text,
	"formula_type" varchar(20) DEFAULT 'ratio',
	"result_type" varchar(20) DEFAULT 'percentage',
	"required_columns" text[],
	"default_filters" text,
	"rounding_precision" integer DEFAULT 2,
	"is_active" integer DEFAULT 1 NOT NULL,
	"is_seeded" integer DEFAULT 0 NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cube_column_config" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cube_id" varchar NOT NULL,
	"column_index" integer NOT NULL,
	"original_name" text NOT NULL,
	"display_name" text,
	"column_type" varchar(20) DEFAULT 'dimension' NOT NULL,
	"data_type" varchar(20) DEFAULT 'text' NOT NULL,
	"description" text,
	"aliases" text[],
	"aggregation_rule" varchar(20) DEFAULT 'sum',
	"hierarchy_ref" varchar,
	"use_for_sql" integer DEFAULT 1 NOT NULL,
	"use_for_rag" integer DEFAULT 1 NOT NULL,
	"sample_values" text[],
	"is_nullable" integer DEFAULT 1 NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cube_column_mappings" (
	"id" varchar(255) PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cube_id" varchar(255) NOT NULL,
	"column_name" varchar(255) NOT NULL,
	"column_type" varchar(50) DEFAULT 'dimension',
	"db_column_name" varchar(255)
);
--> statement-breakpoint
CREATE TABLE "cube_column_relationships" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cube_id" varchar NOT NULL,
	"from_column" text NOT NULL,
	"to_column" text NOT NULL,
	"relationship_type" varchar(30) NOT NULL,
	"role" varchar(30),
	"metric_name" text,
	"description" text NOT NULL,
	"is_active" integer DEFAULT 1 NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cube_column_values" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cube_id" varchar NOT NULL,
	"column_name" text NOT NULL,
	"value_name" text NOT NULL,
	"value_description" text NOT NULL,
	"value_aliases" text[],
	"usage_context" text,
	"related_values" text[],
	"is_active" integer DEFAULT 1 NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cube_cost_categories" (
	"id" varchar(255) PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cube_id" varchar(255) NOT NULL,
	"name" varchar(500) NOT NULL,
	"is_summary" boolean DEFAULT false,
	"report_type" varchar(255),
	"relevant_columns" jsonb DEFAULT '[]'::jsonb,
	"created_at" timestamp DEFAULT now(),
	CONSTRAINT "cube_cost_categories_cube_name_unique" UNIQUE("cube_id","name")
);
--> statement-breakpoint
CREATE TABLE "cube_dimensions" (
	"id" varchar(255) PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cube_id" varchar(255) NOT NULL,
	"dimension_type" varchar(100) NOT NULL,
	"code" varchar(255) NOT NULL,
	"name" varchar(500),
	"parent_code" varchar(255),
	"metadata" jsonb DEFAULT '{}'::jsonb,
	CONSTRAINT "cube_dimensions_cube_dim_code_unique" UNIQUE("cube_id","dimension_type","code")
);
--> statement-breakpoint
CREATE TABLE "cube_fact_data" (
	"id" bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY (sequence name "cube_fact_data_id_seq" INCREMENT BY 1 MINVALUE 1 MAXVALUE 9223372036854775807 START WITH 1 CACHE 1),
	"cube_id" varchar(255) NOT NULL,
	"cost_category" varchar(500),
	"year" integer,
	"month" integer,
	"region_entity" varchar(255),
	"onsite_offshore" varchar(100),
	"sector" varchar(255),
	"project_gb" varchar(255),
	"planning_gb" varchar(255),
	"section" varchar(255),
	"resource_type" varchar(100),
	"employee_number" varchar(100),
	"employee_name" varchar(500),
	"salary_level" varchar(100),
	"project_id" varchar(255),
	"cost_center" varchar(255),
	"gl_account" varchar(255),
	"split_itrams_sds" varchar(255),
	"order_reason" varchar(255),
	"fund" varchar(255),
	"proj_top_bu" varchar(255),
	"proj_bu" varchar(255),
	"proj_top_section" varchar(255),
	"proj_section" varchar(255),
	"proj_dept" varchar(255),
	"proj_group" varchar(255),
	"rate_classification" varchar(255),
	"skillset_classification" varchar(255),
	"service_area" varchar(255),
	"attrition" varchar(255),
	"attrition_type" varchar(255),
	"version" varchar(100),
	"billed_capacity" numeric,
	"allocated_capacity" numeric,
	"vkm_capacity" numeric,
	"ms_capacity" numeric,
	"not_allocated_capacity" numeric,
	"non_linear_capacity" numeric,
	"sl2_allocated_capacity" numeric,
	"sl2_not_allocated_capacity" numeric,
	"not_billed_not_allocated" numeric,
	"not_billed_allocated" numeric,
	"investment_capacity" numeric,
	"total_hours" numeric,
	"billable_hours" numeric,
	"headcount" numeric,
	"capacity" numeric,
	"amount_usd" numeric,
	"amount_inr" numeric,
	"srn_payable_pmo" numeric,
	"payable_allocated_cap" numeric,
	"payable_ms_cap" numeric,
	"payable_vkm_cap" numeric,
	"payable_not_allocated_cap" numeric,
	"payable_non_linear_cap" numeric,
	"payable_investment_cap" numeric,
	"payable_not_billed_allocated" numeric,
	"payable_not_billed_not_allocated" numeric,
	"payable_unbilled_cap_with_po" numeric,
	"ingested_at" timestamp DEFAULT now(),
	"source_row_number" integer,
	"row_data" jsonb,
	"include_exclude" varchar(50),
	"new_service_area" varchar(255),
	"proj_sub_service_area" varchar(255),
	"res_sub_service_area" varchar(255),
	"vkm_code" varchar(255),
	"res_dept" varchar(255),
	"cost_type" varchar(255),
	"cost_category_class" varchar(255),
	"sub_cost_category" varchar(255),
	"profit_center" varchar(255),
	"prft_flag" varchar(50),
	"rdate" varchar(100),
	"released_status" varchar(100),
	"project_nonproject" varchar(100),
	"effort_type" varchar(255),
	"res_bu" varchar(255),
	"res_section" varchar(255),
	"report" varchar(255),
	"bp_rate" numeric,
	"entity_category" varchar(255),
	"entity_sub_category" varchar(255)
);
--> statement-breakpoint
CREATE TABLE "cube_filter_rules" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cube_id" varchar NOT NULL,
	"filter_name" text NOT NULL,
	"filter_aliases" text[],
	"description" text NOT NULL,
	"sql_predicate" text NOT NULL,
	"target_column" text,
	"is_default" integer DEFAULT 0 NOT NULL,
	"is_active" integer DEFAULT 1 NOT NULL,
	"is_seeded" integer DEFAULT 0 NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cube_ingestion_jobs" (
	"id" varchar(255) PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cube_id" varchar(255) NOT NULL,
	"document_id" varchar(255),
	"status" varchar(20) DEFAULT 'queued' NOT NULL,
	"total_rows" integer DEFAULT 0,
	"processed_rows" integer DEFAULT 0,
	"error_message" text,
	"file_name" varchar(500),
	"created_at" timestamp with time zone DEFAULT now(),
	"started_at" timestamp with time zone,
	"completed_at" timestamp with time zone
);
--> statement-breakpoint
CREATE TABLE "cube_metadata" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cube_id" varchar NOT NULL,
	"entities" jsonb,
	"metrics" jsonb,
	"periods" jsonb,
	"custom_fields" jsonb,
	"updated_by" varchar NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	CONSTRAINT "cube_metadata_cube_id_unique" UNIQUE("cube_id")
);
--> statement-breakpoint
CREATE TABLE "cube_plan_data" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cube_id" varchar NOT NULL,
	"year" integer NOT NULL,
	"month" integer NOT NULL,
	"plan_type" varchar(50) NOT NULL,
	"entity" varchar(100),
	"gb" varchar(100),
	"particulars" varchar(255),
	"sub_category" varchar(100),
	"cost_value" text,
	"value_percent" text,
	"page" varchar(100),
	"source_file" varchar(255),
	"ingested_at" timestamp DEFAULT now(),
	"company_id" varchar(255),
	"statement_type" varchar(50),
	"view_type" varchar(50),
	"subsidiary" varchar(255),
	"location" varchar(255),
	"ds" varchar(255),
	"account_code" varchar(100),
	"account_name" varchar(500),
	"bs_category" varchar(255),
	"cash_category" varchar(255),
	"amount_lc" double precision,
	"fx_rate" double precision,
	"amount_usd" double precision
);
--> statement-breakpoint
CREATE TABLE "cube_query_jobs" (
	"id" varchar(255) PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cube_id" varchar(255),
	"user_id" varchar(255),
	"query_text" text NOT NULL,
	"intent_json" jsonb,
	"generated_sql" text,
	"status" varchar(50) DEFAULT 'pending',
	"result_count" integer,
	"result_data" jsonb,
	"execution_ms" integer,
	"error_message" text,
	"created_at" timestamp DEFAULT now(),
	"completed_at" timestamp
);
--> statement-breakpoint
CREATE TABLE "cube_query_patterns" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cube_id" varchar NOT NULL,
	"pattern_name" text NOT NULL,
	"pattern_description" text NOT NULL,
	"trigger_phrases" text[],
	"sql_template" text NOT NULL,
	"template_variables" jsonb,
	"example_question" text,
	"example_sql" text,
	"category" varchar(50) DEFAULT 'general',
	"is_active" integer DEFAULT 1 NOT NULL,
	"is_seeded" integer DEFAULT 0 NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cube_schema_versions" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cube_id" varchar NOT NULL,
	"version" integer NOT NULL,
	"column_names" text[] NOT NULL,
	"column_hash" text NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cube_user_access" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"cube_id" varchar NOT NULL,
	"user_email" text NOT NULL,
	"enabled" integer DEFAULT 1 NOT NULL,
	"granted_by" varchar NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "cubes" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"domain_id" varchar NOT NULL,
	"name" text NOT NULL,
	"description" text,
	"source_type" varchar(20) DEFAULT 'manual' NOT NULL,
	"connector_id" varchar,
	"ingestion_config" text,
	"created_by" varchar NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "data_sources" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" varchar NOT NULL,
	"type" varchar(50) NOT NULL,
	"label" text NOT NULL,
	"config" jsonb NOT NULL,
	"status" varchar(50) DEFAULT 'active' NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "device_trust" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" varchar NOT NULL,
	"device_token_hash" text NOT NULL,
	"device_fingerprint" text,
	"user_agent" text,
	"ip_address" varchar(45),
	"expires_at" timestamp NOT NULL,
	"last_used_at" timestamp DEFAULT now() NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	CONSTRAINT "device_trust_device_token_hash_unique" UNIQUE("device_token_hash")
);
--> statement-breakpoint
CREATE TABLE "document_chunks" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"document_id" varchar NOT NULL,
	"chunk_text" text NOT NULL,
	"chunk_index" integer NOT NULL,
	"token_count" integer,
	"metadata" jsonb,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "document_embeddings" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"chunk_id" varchar NOT NULL,
	"embedding" vector(1024),
	"embedding_3072" vector(3072),
	"model_name" varchar(100) DEFAULT 'mxbai-embed-large',
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "document_processing" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"document_id" varchar NOT NULL,
	"status" varchar(50) DEFAULT 'pending' NOT NULL,
	"total_chunks" integer,
	"processed_chunks" integer,
	"company_name" text,
	"error_message" text,
	"started_at" timestamp,
	"completed_at" timestamp,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "documents" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" varchar NOT NULL,
	"name" text NOT NULL,
	"file_path" text NOT NULL,
	"file_size" text NOT NULL,
	"file_type" text NOT NULL,
	"cloud_source" text,
	"cloud_file_id" text,
	"cloud_url" text,
	"uploaded_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "domain_api_connectors" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"domain_id" varchar NOT NULL,
	"connector_type" varchar(50) NOT NULL,
	"name" varchar(100) NOT NULL,
	"enabled" integer DEFAULT 1 NOT NULL,
	"config" jsonb DEFAULT '{}'::jsonb NOT NULL,
	"tags" text[],
	"status" varchar(20) DEFAULT 'pending',
	"last_sync_at" timestamp,
	"last_sync_result" text,
	"document_count" integer DEFAULT 0,
	"target_cube_id" varchar,
	"schedule_enabled" integer DEFAULT 0 NOT NULL,
	"schedule_hour" integer DEFAULT 6,
	"schedule_minute" integer DEFAULT 0,
	"schedule_timezone" varchar(50) DEFAULT 'Asia/Kolkata',
	"blob_prefix" varchar,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	"updated_by" varchar
);
--> statement-breakpoint
CREATE TABLE "domain_hierarchy_config" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"domain_id" varchar NOT NULL,
	"hierarchy_name" text NOT NULL,
	"description" text,
	"levels" text[] NOT NULL,
	"column_mappings" jsonb,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "domain_scheduler_config" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"domain_id" varchar NOT NULL,
	"enabled" integer DEFAULT 0 NOT NULL,
	"hour" integer DEFAULT 6 NOT NULL,
	"minute" integer DEFAULT 0 NOT NULL,
	"timezone" varchar(50) DEFAULT 'Asia/Kolkata' NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	"updated_by" varchar,
	CONSTRAINT "domain_scheduler_config_domain_id_unique" UNIQUE("domain_id")
);
--> statement-breakpoint
CREATE TABLE "domain_users" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"domain_id" varchar NOT NULL,
	"email" text NOT NULL,
	"role" varchar(20) DEFAULT 'standard' NOT NULL,
	"hardcoded_otp" varchar(10),
	"invited_by" varchar NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "domains" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"name" text NOT NULL,
	"admin_email" text NOT NULL,
	"company_id" varchar,
	"user_quota" integer DEFAULT 50,
	"default_otp" varchar(10),
	"auth_method" varchar(20) DEFAULT 'otp' NOT NULL,
	"sso_tenant_id" text,
	"sso_client_id" text,
	"sso_client_secret" text,
	"sso_group_id" text,
	"sso_default_role" varchar(20) DEFAULT 'standard' NOT NULL,
	"email_provider" varchar(20) DEFAULT 'default',
	"email_smtp_user" text,
	"email_smtp_pass" text,
	"email_from_address" text,
	"email_from_name" text,
	"ai_provider" varchar(20) DEFAULT 'ollama',
	"ai_endpoint" text,
	"ai_api_key" text,
	"ai_chat_model" text,
	"ai_chat_api_version" text,
	"ai_embedding_model" text,
	"ai_embedding_api_version" text,
	"ai_system_prompt" text,
	"created_by" varchar NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	CONSTRAINT "domains_name_unique" UNIQUE("name")
);
--> statement-breakpoint
CREATE TABLE "enterprise_document_chunks" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"document_id" varchar NOT NULL,
	"company_id" varchar NOT NULL,
	"cube_id" varchar,
	"chunk_text" text NOT NULL,
	"chunk_index" integer NOT NULL,
	"token_count" integer,
	"metadata" jsonb,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "enterprise_document_embeddings" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"chunk_id" varchar NOT NULL,
	"company_id" varchar NOT NULL,
	"cube_id" varchar,
	"embedding" vector(1024),
	"embedding_3072" vector(3072),
	"model_name" varchar(100) DEFAULT 'mxbai-embed-large',
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "enterprise_document_processing" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"document_id" varchar NOT NULL,
	"company_id" varchar NOT NULL,
	"status" varchar(50) DEFAULT 'pending' NOT NULL,
	"total_chunks" integer,
	"processed_chunks" integer,
	"error_message" text,
	"started_at" timestamp,
	"completed_at" timestamp,
	"created_at" timestamp DEFAULT now() NOT NULL,
	CONSTRAINT "enterprise_document_processing_document_id_unique" UNIQUE("document_id")
);
--> statement-breakpoint
CREATE TABLE "enterprise_documents" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"company_id" varchar NOT NULL,
	"domain_id" varchar,
	"cube_id" varchar,
	"uploaded_by" varchar NOT NULL,
	"name" text NOT NULL,
	"file_path" text NOT NULL,
	"file_size" text NOT NULL,
	"file_type" text NOT NULL,
	"source" varchar(50) DEFAULT 'manual' NOT NULL,
	"version" integer DEFAULT 1 NOT NULL,
	"is_active" integer DEFAULT 1 NOT NULL,
	"previous_version_id" varchar,
	"anaplan_metadata" jsonb,
	"uploaded_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "geography_mappings" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"company_id" varchar NOT NULL,
	"pattern" text NOT NULL,
	"geography" text NOT NULL,
	"match_type" varchar(20) DEFAULT 'contains' NOT NULL,
	"priority" integer DEFAULT 0 NOT NULL,
	"is_active" integer DEFAULT 1 NOT NULL,
	"created_by" varchar NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "invitations" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"email" text NOT NULL,
	"token" text NOT NULL,
	"invited_by" varchar NOT NULL,
	"expires_at" timestamp NOT NULL,
	"status" varchar(20) DEFAULT 'pending' NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"accepted_at" timestamp,
	CONSTRAINT "invitations_email_unique" UNIQUE("email"),
	CONSTRAINT "invitations_token_unique" UNIQUE("token")
);
--> statement-breakpoint
CREATE TABLE "kiosk_chats" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" varchar NOT NULL,
	"domain_id" varchar NOT NULL,
	"title" text DEFAULT 'Kiosk Chat' NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "kiosk_faq_documents" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"domain_id" varchar NOT NULL,
	"name" text NOT NULL,
	"file_path" text NOT NULL,
	"file_size" text NOT NULL,
	"file_type" text NOT NULL,
	"billing_type" varchar(100),
	"status" varchar(50) DEFAULT 'pending' NOT NULL,
	"uploaded_by" varchar NOT NULL,
	"uploaded_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "kiosk_faq_entries" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"document_id" varchar NOT NULL,
	"domain_id" varchar NOT NULL,
	"billing_category" text NOT NULL,
	"question" text NOT NULL,
	"answer" text NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "kiosk_messages" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"chat_id" varchar NOT NULL,
	"content" text NOT NULL,
	"role" varchar(20) NOT NULL,
	"sources" jsonb,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "messages" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"chat_id" varchar NOT NULL,
	"content" text NOT NULL,
	"role" text NOT NULL,
	"metadata" jsonb,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "otp_codes" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" varchar NOT NULL,
	"code_hash" text NOT NULL,
	"expires_at" timestamp NOT NULL,
	"consumed_at" timestamp,
	"attempts" integer DEFAULT 0 NOT NULL,
	"context" varchar(50) NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "query_audit" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"chat_id" varchar NOT NULL,
	"message_id" varchar,
	"query" text NOT NULL,
	"sources_used" jsonb NOT NULL,
	"sources_succeeded" jsonb,
	"sources_failed" jsonb,
	"latency_ms" integer,
	"created_at" timestamp DEFAULT now() NOT NULL
);
--> statement-breakpoint
CREATE TABLE "scheduler_config" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"enabled" integer DEFAULT 0 NOT NULL,
	"hour" integer DEFAULT 6 NOT NULL,
	"minute" integer DEFAULT 0 NOT NULL,
	"timezone" varchar(50) DEFAULT 'Asia/Kolkata' NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	"updated_by" varchar
);
--> statement-breakpoint
CREATE TABLE "session" (
	"sid" varchar PRIMARY KEY NOT NULL,
	"sess" json NOT NULL,
	"expire" timestamp NOT NULL
);
--> statement-breakpoint
CREATE TABLE "user_settings" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"user_id" varchar NOT NULL,
	"enterprise_enabled" integer DEFAULT 0 NOT NULL,
	"active_company_id" varchar,
	"connector_preferences" text,
	"cube_preferences" text,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	CONSTRAINT "user_settings_user_id_unique" UNIQUE("user_id")
);
--> statement-breakpoint
CREATE TABLE "users" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"username" text NOT NULL,
	"password" text,
	"display_name" text NOT NULL,
	"role" varchar(20) DEFAULT 'standard' NOT NULL,
	"last_login_at" timestamp,
	CONSTRAINT "users_username_unique" UNIQUE("username")
);
--> statement-breakpoint
CREATE TABLE "web_search_cache" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"query_hash" varchar(64) NOT NULL,
	"query" text NOT NULL,
	"results" jsonb NOT NULL,
	"expires_at" timestamp NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	CONSTRAINT "web_search_cache_query_hash_unique" UNIQUE("query_hash")
);
--> statement-breakpoint
ALTER TABLE "anaplan_automation_logs" ADD CONSTRAINT "anaplan_automation_logs_company_id_companies_id_fk" FOREIGN KEY ("company_id") REFERENCES "public"."companies"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "anaplan_automation_logs" ADD CONSTRAINT "anaplan_automation_logs_triggered_by_users_id_fk" FOREIGN KEY ("triggered_by") REFERENCES "public"."users"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "azure_blob_file_registry" ADD CONSTRAINT "azure_blob_file_registry_connector_id_domain_api_connectors_id_fk" FOREIGN KEY ("connector_id") REFERENCES "public"."domain_api_connectors"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "board_data_sources" ADD CONSTRAINT "board_data_sources_board_id_boards_id_fk" FOREIGN KEY ("board_id") REFERENCES "public"."boards"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "board_documents" ADD CONSTRAINT "board_documents_board_id_boards_id_fk" FOREIGN KEY ("board_id") REFERENCES "public"."boards"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "board_documents" ADD CONSTRAINT "board_documents_document_id_documents_id_fk" FOREIGN KEY ("document_id") REFERENCES "public"."documents"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "board_threads" ADD CONSTRAINT "board_threads_board_id_boards_id_fk" FOREIGN KEY ("board_id") REFERENCES "public"."boards"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "board_threads" ADD CONSTRAINT "board_threads_chat_id_chats_id_fk" FOREIGN KEY ("chat_id") REFERENCES "public"."chats"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "boards" ADD CONSTRAINT "boards_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "boards" ADD CONSTRAINT "boards_template_id_board_templates_id_fk" FOREIGN KEY ("template_id") REFERENCES "public"."board_templates"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "chat_documents" ADD CONSTRAINT "chat_documents_chat_id_chats_id_fk" FOREIGN KEY ("chat_id") REFERENCES "public"."chats"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "chat_documents" ADD CONSTRAINT "chat_documents_document_id_documents_id_fk" FOREIGN KEY ("document_id") REFERENCES "public"."documents"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "chat_sources" ADD CONSTRAINT "chat_sources_chat_id_chats_id_fk" FOREIGN KEY ("chat_id") REFERENCES "public"."chats"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "chat_sources" ADD CONSTRAINT "chat_sources_source_id_data_sources_id_fk" FOREIGN KEY ("source_id") REFERENCES "public"."data_sources"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "chats" ADD CONSTRAINT "chats_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "company_memberships" ADD CONSTRAINT "company_memberships_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "company_memberships" ADD CONSTRAINT "company_memberships_company_id_companies_id_fk" FOREIGN KEY ("company_id") REFERENCES "public"."companies"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_business_terms" ADD CONSTRAINT "cube_business_terms_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_calculation_rules" ADD CONSTRAINT "cube_calculation_rules_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_column_config" ADD CONSTRAINT "cube_column_config_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_column_mappings" ADD CONSTRAINT "cube_column_mappings_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_column_relationships" ADD CONSTRAINT "cube_column_relationships_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_column_values" ADD CONSTRAINT "cube_column_values_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_cost_categories" ADD CONSTRAINT "cube_cost_categories_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_dimensions" ADD CONSTRAINT "cube_dimensions_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_fact_data" ADD CONSTRAINT "cube_fact_data_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_filter_rules" ADD CONSTRAINT "cube_filter_rules_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_ingestion_jobs" ADD CONSTRAINT "cube_ingestion_jobs_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_metadata" ADD CONSTRAINT "cube_metadata_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_metadata" ADD CONSTRAINT "cube_metadata_updated_by_users_id_fk" FOREIGN KEY ("updated_by") REFERENCES "public"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_plan_data" ADD CONSTRAINT "cube_plan_data_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_query_jobs" ADD CONSTRAINT "cube_query_jobs_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_query_jobs" ADD CONSTRAINT "cube_query_jobs_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_query_patterns" ADD CONSTRAINT "cube_query_patterns_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_schema_versions" ADD CONSTRAINT "cube_schema_versions_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_user_access" ADD CONSTRAINT "cube_user_access_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cube_user_access" ADD CONSTRAINT "cube_user_access_granted_by_users_id_fk" FOREIGN KEY ("granted_by") REFERENCES "public"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cubes" ADD CONSTRAINT "cubes_domain_id_domains_id_fk" FOREIGN KEY ("domain_id") REFERENCES "public"."domains"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "cubes" ADD CONSTRAINT "cubes_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "public"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "data_sources" ADD CONSTRAINT "data_sources_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "device_trust" ADD CONSTRAINT "device_trust_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "document_chunks" ADD CONSTRAINT "document_chunks_document_id_documents_id_fk" FOREIGN KEY ("document_id") REFERENCES "public"."documents"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "document_embeddings" ADD CONSTRAINT "document_embeddings_chunk_id_document_chunks_id_fk" FOREIGN KEY ("chunk_id") REFERENCES "public"."document_chunks"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "document_processing" ADD CONSTRAINT "document_processing_document_id_documents_id_fk" FOREIGN KEY ("document_id") REFERENCES "public"."documents"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "documents" ADD CONSTRAINT "documents_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "domain_api_connectors" ADD CONSTRAINT "domain_api_connectors_domain_id_domains_id_fk" FOREIGN KEY ("domain_id") REFERENCES "public"."domains"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "domain_api_connectors" ADD CONSTRAINT "domain_api_connectors_target_cube_id_cubes_id_fk" FOREIGN KEY ("target_cube_id") REFERENCES "public"."cubes"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "domain_api_connectors" ADD CONSTRAINT "domain_api_connectors_updated_by_users_id_fk" FOREIGN KEY ("updated_by") REFERENCES "public"."users"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "domain_hierarchy_config" ADD CONSTRAINT "domain_hierarchy_config_domain_id_domains_id_fk" FOREIGN KEY ("domain_id") REFERENCES "public"."domains"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "domain_scheduler_config" ADD CONSTRAINT "domain_scheduler_config_domain_id_domains_id_fk" FOREIGN KEY ("domain_id") REFERENCES "public"."domains"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "domain_scheduler_config" ADD CONSTRAINT "domain_scheduler_config_updated_by_users_id_fk" FOREIGN KEY ("updated_by") REFERENCES "public"."users"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "domain_users" ADD CONSTRAINT "domain_users_domain_id_domains_id_fk" FOREIGN KEY ("domain_id") REFERENCES "public"."domains"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "domain_users" ADD CONSTRAINT "domain_users_invited_by_users_id_fk" FOREIGN KEY ("invited_by") REFERENCES "public"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "domains" ADD CONSTRAINT "domains_company_id_companies_id_fk" FOREIGN KEY ("company_id") REFERENCES "public"."companies"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "domains" ADD CONSTRAINT "domains_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "public"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "enterprise_document_chunks" ADD CONSTRAINT "enterprise_document_chunks_document_id_enterprise_documents_id_fk" FOREIGN KEY ("document_id") REFERENCES "public"."enterprise_documents"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "enterprise_document_chunks" ADD CONSTRAINT "enterprise_document_chunks_company_id_companies_id_fk" FOREIGN KEY ("company_id") REFERENCES "public"."companies"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "enterprise_document_chunks" ADD CONSTRAINT "enterprise_document_chunks_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "enterprise_document_embeddings" ADD CONSTRAINT "enterprise_document_embeddings_chunk_id_enterprise_document_chunks_id_fk" FOREIGN KEY ("chunk_id") REFERENCES "public"."enterprise_document_chunks"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "enterprise_document_embeddings" ADD CONSTRAINT "enterprise_document_embeddings_company_id_companies_id_fk" FOREIGN KEY ("company_id") REFERENCES "public"."companies"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "enterprise_document_embeddings" ADD CONSTRAINT "enterprise_document_embeddings_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "enterprise_document_processing" ADD CONSTRAINT "enterprise_document_processing_document_id_enterprise_documents_id_fk" FOREIGN KEY ("document_id") REFERENCES "public"."enterprise_documents"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "enterprise_document_processing" ADD CONSTRAINT "enterprise_document_processing_company_id_companies_id_fk" FOREIGN KEY ("company_id") REFERENCES "public"."companies"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "enterprise_documents" ADD CONSTRAINT "enterprise_documents_company_id_companies_id_fk" FOREIGN KEY ("company_id") REFERENCES "public"."companies"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "enterprise_documents" ADD CONSTRAINT "enterprise_documents_domain_id_domains_id_fk" FOREIGN KEY ("domain_id") REFERENCES "public"."domains"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "enterprise_documents" ADD CONSTRAINT "enterprise_documents_cube_id_cubes_id_fk" FOREIGN KEY ("cube_id") REFERENCES "public"."cubes"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "enterprise_documents" ADD CONSTRAINT "enterprise_documents_uploaded_by_users_id_fk" FOREIGN KEY ("uploaded_by") REFERENCES "public"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "enterprise_documents" ADD CONSTRAINT "enterprise_documents_previous_version_id_enterprise_documents_id_fk" FOREIGN KEY ("previous_version_id") REFERENCES "public"."enterprise_documents"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "geography_mappings" ADD CONSTRAINT "geography_mappings_company_id_companies_id_fk" FOREIGN KEY ("company_id") REFERENCES "public"."companies"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "geography_mappings" ADD CONSTRAINT "geography_mappings_created_by_users_id_fk" FOREIGN KEY ("created_by") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "invitations" ADD CONSTRAINT "invitations_invited_by_users_id_fk" FOREIGN KEY ("invited_by") REFERENCES "public"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "kiosk_chats" ADD CONSTRAINT "kiosk_chats_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "kiosk_chats" ADD CONSTRAINT "kiosk_chats_domain_id_domains_id_fk" FOREIGN KEY ("domain_id") REFERENCES "public"."domains"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "kiosk_faq_documents" ADD CONSTRAINT "kiosk_faq_documents_domain_id_domains_id_fk" FOREIGN KEY ("domain_id") REFERENCES "public"."domains"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "kiosk_faq_documents" ADD CONSTRAINT "kiosk_faq_documents_uploaded_by_users_id_fk" FOREIGN KEY ("uploaded_by") REFERENCES "public"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "kiosk_faq_entries" ADD CONSTRAINT "kiosk_faq_entries_document_id_kiosk_faq_documents_id_fk" FOREIGN KEY ("document_id") REFERENCES "public"."kiosk_faq_documents"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "kiosk_faq_entries" ADD CONSTRAINT "kiosk_faq_entries_domain_id_domains_id_fk" FOREIGN KEY ("domain_id") REFERENCES "public"."domains"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "kiosk_messages" ADD CONSTRAINT "kiosk_messages_chat_id_kiosk_chats_id_fk" FOREIGN KEY ("chat_id") REFERENCES "public"."kiosk_chats"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "messages" ADD CONSTRAINT "messages_chat_id_chats_id_fk" FOREIGN KEY ("chat_id") REFERENCES "public"."chats"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "otp_codes" ADD CONSTRAINT "otp_codes_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "query_audit" ADD CONSTRAINT "query_audit_chat_id_chats_id_fk" FOREIGN KEY ("chat_id") REFERENCES "public"."chats"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "query_audit" ADD CONSTRAINT "query_audit_message_id_messages_id_fk" FOREIGN KEY ("message_id") REFERENCES "public"."messages"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "scheduler_config" ADD CONSTRAINT "scheduler_config_updated_by_users_id_fk" FOREIGN KEY ("updated_by") REFERENCES "public"."users"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "user_settings" ADD CONSTRAINT "user_settings_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "user_settings" ADD CONSTRAINT "user_settings_active_company_id_companies_id_fk" FOREIGN KEY ("active_company_id") REFERENCES "public"."companies"("id") ON DELETE set null ON UPDATE no action;--> statement-breakpoint
CREATE INDEX "anaplan_automation_logs_company_id_idx" ON "anaplan_automation_logs" USING btree ("company_id");--> statement-breakpoint
CREATE INDEX "anaplan_automation_logs_status_idx" ON "anaplan_automation_logs" USING btree ("status");--> statement-breakpoint
CREATE INDEX "anaplan_automation_logs_trigger_type_idx" ON "anaplan_automation_logs" USING btree ("trigger_type");--> statement-breakpoint
CREATE INDEX "anaplan_automation_logs_created_at_idx" ON "anaplan_automation_logs" USING btree ("created_at");--> statement-breakpoint
CREATE UNIQUE INDEX "azure_blob_registry_connector_blob_idx" ON "azure_blob_file_registry" USING btree ("connector_id","blob_name");--> statement-breakpoint
CREATE INDEX "azure_blob_registry_connector_idx" ON "azure_blob_file_registry" USING btree ("connector_id");--> statement-breakpoint
CREATE INDEX "board_data_sources_board_id_idx" ON "board_data_sources" USING btree ("board_id");--> statement-breakpoint
CREATE INDEX "board_data_sources_position_idx" ON "board_data_sources" USING btree ("board_id","position");--> statement-breakpoint
CREATE INDEX "board_documents_board_id_idx" ON "board_documents" USING btree ("board_id");--> statement-breakpoint
CREATE INDEX "board_documents_document_id_idx" ON "board_documents" USING btree ("document_id");--> statement-breakpoint
CREATE UNIQUE INDEX "board_documents_unique_board_doc_idx" ON "board_documents" USING btree ("board_id","document_id");--> statement-breakpoint
CREATE INDEX "board_templates_slug_idx" ON "board_templates" USING btree ("slug");--> statement-breakpoint
CREATE INDEX "board_threads_board_id_idx" ON "board_threads" USING btree ("board_id");--> statement-breakpoint
CREATE INDEX "board_threads_chat_id_idx" ON "board_threads" USING btree ("chat_id");--> statement-breakpoint
CREATE UNIQUE INDEX "board_threads_unique_board_chat_idx" ON "board_threads" USING btree ("board_id","chat_id");--> statement-breakpoint
CREATE INDEX "boards_user_id_idx" ON "boards" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "boards_template_id_idx" ON "boards" USING btree ("template_id");--> statement-breakpoint
CREATE INDEX "chat_documents_chat_id_idx" ON "chat_documents" USING btree ("chat_id");--> statement-breakpoint
CREATE INDEX "chat_documents_document_id_idx" ON "chat_documents" USING btree ("document_id");--> statement-breakpoint
CREATE INDEX "chat_sources_chat_id_idx" ON "chat_sources" USING btree ("chat_id");--> statement-breakpoint
CREATE INDEX "chat_sources_source_id_idx" ON "chat_sources" USING btree ("source_id");--> statement-breakpoint
CREATE INDEX "chats_user_id_idx" ON "chats" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "companies_slug_idx" ON "companies" USING btree ("slug");--> statement-breakpoint
CREATE INDEX "company_memberships_user_id_idx" ON "company_memberships" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "company_memberships_company_id_idx" ON "company_memberships" USING btree ("company_id");--> statement-breakpoint
CREATE INDEX "cube_business_terms_cube_id_idx" ON "cube_business_terms" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "cube_business_terms_term_name_idx" ON "cube_business_terms" USING btree ("term_name");--> statement-breakpoint
CREATE INDEX "cube_business_terms_category_idx" ON "cube_business_terms" USING btree ("category");--> statement-breakpoint
CREATE INDEX "cube_calculation_rules_cube_id_idx" ON "cube_calculation_rules" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "cube_calculation_rules_name_idx" ON "cube_calculation_rules" USING btree ("calculation_name");--> statement-breakpoint
CREATE INDEX "cube_column_config_cube_id_idx" ON "cube_column_config" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "cube_column_config_column_index_idx" ON "cube_column_config" USING btree ("column_index");--> statement-breakpoint
CREATE INDEX "cube_column_config_column_type_idx" ON "cube_column_config" USING btree ("column_type");--> statement-breakpoint
CREATE UNIQUE INDEX "cube_column_config_cube_column_unique" ON "cube_column_config" USING btree ("cube_id","column_index");--> statement-breakpoint
CREATE INDEX "cube_column_mappings_cube_id_idx" ON "cube_column_mappings" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "cube_col_rel_cube_id_idx" ON "cube_column_relationships" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "cube_col_rel_from_col_idx" ON "cube_column_relationships" USING btree ("from_column");--> statement-breakpoint
CREATE INDEX "cube_col_rel_metric_idx" ON "cube_column_relationships" USING btree ("metric_name");--> statement-breakpoint
CREATE INDEX "cube_column_values_cube_id_idx" ON "cube_column_values" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "cube_column_values_column_name_idx" ON "cube_column_values" USING btree ("column_name");--> statement-breakpoint
CREATE UNIQUE INDEX "cube_column_values_unique" ON "cube_column_values" USING btree ("cube_id","column_name","value_name");--> statement-breakpoint
CREATE INDEX "cube_cost_categories_cube_id_idx" ON "cube_cost_categories" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "cube_cost_categories_name_idx" ON "cube_cost_categories" USING btree ("name");--> statement-breakpoint
CREATE INDEX "cube_dimensions_cube_id_idx" ON "cube_dimensions" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "cube_dimensions_type_idx" ON "cube_dimensions" USING btree ("dimension_type");--> statement-breakpoint
CREATE INDEX "cube_dimensions_code_idx" ON "cube_dimensions" USING btree ("code");--> statement-breakpoint
CREATE INDEX "cube_fact_data_cube_id_idx" ON "cube_fact_data" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "cube_fact_data_year_month_idx" ON "cube_fact_data" USING btree ("year","month");--> statement-breakpoint
CREATE INDEX "cube_fact_data_cost_category_idx" ON "cube_fact_data" USING btree ("cost_category");--> statement-breakpoint
CREATE INDEX "cube_fact_data_sector_idx" ON "cube_fact_data" USING btree ("sector");--> statement-breakpoint
CREATE INDEX "cube_filter_rules_cube_id_idx" ON "cube_filter_rules" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "cube_filter_rules_name_idx" ON "cube_filter_rules" USING btree ("filter_name");--> statement-breakpoint
CREATE INDEX "cube_ingestion_jobs_cube_id_idx" ON "cube_ingestion_jobs" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "cube_ingestion_jobs_status_idx" ON "cube_ingestion_jobs" USING btree ("status");--> statement-breakpoint
CREATE INDEX "cube_metadata_cube_id_idx" ON "cube_metadata" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "cube_plan_data_cube_id_idx" ON "cube_plan_data" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "cube_plan_data_plan_type_idx" ON "cube_plan_data" USING btree ("plan_type");--> statement-breakpoint
CREATE INDEX "cube_plan_data_entity_idx" ON "cube_plan_data" USING btree ("entity");--> statement-breakpoint
CREATE INDEX "cube_plan_data_particulars_idx" ON "cube_plan_data" USING btree ("particulars");--> statement-breakpoint
CREATE INDEX "cube_plan_data_year_month_idx" ON "cube_plan_data" USING btree ("year","month");--> statement-breakpoint
CREATE INDEX "cube_plan_data_statement_type_idx" ON "cube_plan_data" USING btree ("statement_type");--> statement-breakpoint
CREATE INDEX "cube_plan_data_company_id_idx" ON "cube_plan_data" USING btree ("company_id");--> statement-breakpoint
CREATE INDEX "cube_query_jobs_cube_id_idx" ON "cube_query_jobs" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "cube_query_jobs_user_id_idx" ON "cube_query_jobs" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "cube_query_jobs_status_idx" ON "cube_query_jobs" USING btree ("status");--> statement-breakpoint
CREATE INDEX "cube_query_patterns_cube_id_idx" ON "cube_query_patterns" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "cube_query_patterns_name_idx" ON "cube_query_patterns" USING btree ("pattern_name");--> statement-breakpoint
CREATE INDEX "cube_query_patterns_category_idx" ON "cube_query_patterns" USING btree ("category");--> statement-breakpoint
CREATE INDEX "cube_schema_versions_cube_id_idx" ON "cube_schema_versions" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "cube_schema_versions_version_idx" ON "cube_schema_versions" USING btree ("version");--> statement-breakpoint
CREATE INDEX "cube_user_access_cube_id_idx" ON "cube_user_access" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "cube_user_access_user_email_idx" ON "cube_user_access" USING btree ("user_email");--> statement-breakpoint
CREATE UNIQUE INDEX "cube_user_access_cube_user_unique" ON "cube_user_access" USING btree ("cube_id","user_email");--> statement-breakpoint
CREATE INDEX "cubes_domain_id_idx" ON "cubes" USING btree ("domain_id");--> statement-breakpoint
CREATE INDEX "cubes_name_idx" ON "cubes" USING btree ("name");--> statement-breakpoint
CREATE INDEX "cubes_source_type_idx" ON "cubes" USING btree ("source_type");--> statement-breakpoint
CREATE INDEX "cubes_connector_id_idx" ON "cubes" USING btree ("connector_id");--> statement-breakpoint
CREATE UNIQUE INDEX "cubes_domain_name_unique" ON "cubes" USING btree ("domain_id","name");--> statement-breakpoint
CREATE INDEX "data_sources_user_id_idx" ON "data_sources" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "data_sources_type_idx" ON "data_sources" USING btree ("type");--> statement-breakpoint
CREATE INDEX "device_trust_user_id_idx" ON "device_trust" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "device_trust_device_token_hash_idx" ON "device_trust" USING btree ("device_token_hash");--> statement-breakpoint
CREATE INDEX "device_trust_expires_at_idx" ON "device_trust" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "document_chunks_document_id_idx" ON "document_chunks" USING btree ("document_id");--> statement-breakpoint
CREATE INDEX "document_embeddings_chunk_id_idx" ON "document_embeddings" USING btree ("chunk_id");--> statement-breakpoint
CREATE INDEX "document_processing_document_id_idx" ON "document_processing" USING btree ("document_id");--> statement-breakpoint
CREATE INDEX "documents_user_id_idx" ON "documents" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "domain_api_connectors_domain_id_idx" ON "domain_api_connectors" USING btree ("domain_id");--> statement-breakpoint
CREATE INDEX "domain_api_connectors_type_idx" ON "domain_api_connectors" USING btree ("connector_type");--> statement-breakpoint
CREATE INDEX "domain_api_connectors_enabled_idx" ON "domain_api_connectors" USING btree ("enabled");--> statement-breakpoint
CREATE INDEX "domain_api_connectors_target_cube_id_idx" ON "domain_api_connectors" USING btree ("target_cube_id");--> statement-breakpoint
CREATE INDEX "domain_hierarchy_config_domain_id_idx" ON "domain_hierarchy_config" USING btree ("domain_id");--> statement-breakpoint
CREATE INDEX "domain_hierarchy_config_name_idx" ON "domain_hierarchy_config" USING btree ("hierarchy_name");--> statement-breakpoint
CREATE INDEX "domain_scheduler_config_domain_id_idx" ON "domain_scheduler_config" USING btree ("domain_id");--> statement-breakpoint
CREATE INDEX "domain_users_domain_id_idx" ON "domain_users" USING btree ("domain_id");--> statement-breakpoint
CREATE INDEX "domain_users_email_idx" ON "domain_users" USING btree ("email");--> statement-breakpoint
CREATE UNIQUE INDEX "domain_users_domain_email_idx" ON "domain_users" USING btree ("domain_id","email");--> statement-breakpoint
CREATE INDEX "domains_name_idx" ON "domains" USING btree ("name");--> statement-breakpoint
CREATE INDEX "domains_admin_email_idx" ON "domains" USING btree ("admin_email");--> statement-breakpoint
CREATE INDEX "domains_company_id_idx" ON "domains" USING btree ("company_id");--> statement-breakpoint
CREATE INDEX "enterprise_document_chunks_document_id_idx" ON "enterprise_document_chunks" USING btree ("document_id");--> statement-breakpoint
CREATE INDEX "enterprise_document_chunks_company_id_idx" ON "enterprise_document_chunks" USING btree ("company_id");--> statement-breakpoint
CREATE INDEX "enterprise_document_chunks_cube_id_idx" ON "enterprise_document_chunks" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "enterprise_document_embeddings_chunk_id_idx" ON "enterprise_document_embeddings" USING btree ("chunk_id");--> statement-breakpoint
CREATE INDEX "enterprise_document_embeddings_company_id_idx" ON "enterprise_document_embeddings" USING btree ("company_id");--> statement-breakpoint
CREATE INDEX "enterprise_document_embeddings_cube_id_idx" ON "enterprise_document_embeddings" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "enterprise_document_processing_document_id_idx" ON "enterprise_document_processing" USING btree ("document_id");--> statement-breakpoint
CREATE INDEX "enterprise_document_processing_company_id_idx" ON "enterprise_document_processing" USING btree ("company_id");--> statement-breakpoint
CREATE INDEX "enterprise_documents_company_id_idx" ON "enterprise_documents" USING btree ("company_id");--> statement-breakpoint
CREATE INDEX "enterprise_documents_domain_id_idx" ON "enterprise_documents" USING btree ("domain_id");--> statement-breakpoint
CREATE INDEX "enterprise_documents_cube_id_idx" ON "enterprise_documents" USING btree ("cube_id");--> statement-breakpoint
CREATE INDEX "enterprise_documents_uploaded_by_idx" ON "enterprise_documents" USING btree ("uploaded_by");--> statement-breakpoint
CREATE INDEX "enterprise_documents_source_idx" ON "enterprise_documents" USING btree ("source");--> statement-breakpoint
CREATE INDEX "enterprise_documents_is_active_idx" ON "enterprise_documents" USING btree ("is_active");--> statement-breakpoint
CREATE INDEX "enterprise_documents_version_idx" ON "enterprise_documents" USING btree ("version");--> statement-breakpoint
CREATE INDEX "geography_mappings_company_id_idx" ON "geography_mappings" USING btree ("company_id");--> statement-breakpoint
CREATE INDEX "geography_mappings_pattern_idx" ON "geography_mappings" USING btree ("pattern");--> statement-breakpoint
CREATE INDEX "invitations_email_idx" ON "invitations" USING btree ("email");--> statement-breakpoint
CREATE INDEX "invitations_token_idx" ON "invitations" USING btree ("token");--> statement-breakpoint
CREATE INDEX "invitations_status_idx" ON "invitations" USING btree ("status");--> statement-breakpoint
CREATE INDEX "invitations_expires_at_idx" ON "invitations" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "kiosk_chats_user_id_idx" ON "kiosk_chats" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "kiosk_chats_domain_id_idx" ON "kiosk_chats" USING btree ("domain_id");--> statement-breakpoint
CREATE INDEX "kiosk_faq_documents_domain_id_idx" ON "kiosk_faq_documents" USING btree ("domain_id");--> statement-breakpoint
CREATE INDEX "kiosk_faq_documents_status_idx" ON "kiosk_faq_documents" USING btree ("status");--> statement-breakpoint
CREATE INDEX "kiosk_faq_documents_billing_type_idx" ON "kiosk_faq_documents" USING btree ("billing_type");--> statement-breakpoint
CREATE INDEX "kiosk_faq_entries_document_id_idx" ON "kiosk_faq_entries" USING btree ("document_id");--> statement-breakpoint
CREATE INDEX "kiosk_faq_entries_domain_id_idx" ON "kiosk_faq_entries" USING btree ("domain_id");--> statement-breakpoint
CREATE INDEX "kiosk_faq_entries_billing_category_idx" ON "kiosk_faq_entries" USING btree ("billing_category");--> statement-breakpoint
CREATE INDEX "kiosk_messages_chat_id_idx" ON "kiosk_messages" USING btree ("chat_id");--> statement-breakpoint
CREATE INDEX "messages_chat_id_idx" ON "messages" USING btree ("chat_id");--> statement-breakpoint
CREATE INDEX "otp_codes_user_id_idx" ON "otp_codes" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "otp_codes_expires_at_idx" ON "otp_codes" USING btree ("expires_at");--> statement-breakpoint
CREATE INDEX "otp_codes_context_idx" ON "otp_codes" USING btree ("context");--> statement-breakpoint
CREATE INDEX "query_audit_chat_id_idx" ON "query_audit" USING btree ("chat_id");--> statement-breakpoint
CREATE INDEX "query_audit_message_id_idx" ON "query_audit" USING btree ("message_id");--> statement-breakpoint
CREATE INDEX "session_expire_idx" ON "session" USING btree ("expire");--> statement-breakpoint
CREATE INDEX "user_settings_user_id_idx" ON "user_settings" USING btree ("user_id");--> statement-breakpoint
CREATE INDEX "web_search_cache_query_hash_idx" ON "web_search_cache" USING btree ("query_hash");--> statement-breakpoint
CREATE INDEX "web_search_cache_expires_at_idx" ON "web_search_cache" USING btree ("expires_at");