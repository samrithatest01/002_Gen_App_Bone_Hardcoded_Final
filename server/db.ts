import { drizzle } from 'drizzle-orm/node-postgres'; // Use the node-postgres adapter
import pkg from 'pg'; // PostgreSQL client for Node
import * as schema from '@shared/schema';
import 'dotenv/config';

if (!process.env.DATABASE_URL) {
  throw new Error('DATABASE_URL environment variable is required');
}

// Create a pg Pool instance for your local Postgres
const { Pool } = pkg;
const pool = new Pool({
  connectionString: process.env.DATABASE_URL,
});
// Initialize Drizzle with the pg Pool and your schema
export const db = drizzle(pool, { schema });