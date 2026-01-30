# Convex Authentication Skills

Reusable Claude Code skills for Convex authentication setup, configuration, and debugging.

## Overview

This repository contains three specialized skills for managing Convex authentication in your projects:

1. **setup-google-auth** - Initial Google OAuth authentication setup
2. **add-auth-provider** - Add additional authentication providers (GitHub, Apple, etc.)
3. **debug-auth** - Debug and resolve authentication issues

These skills are designed to work with projects using:
- **@convex-dev/auth** - Convex authentication library
- **@auth/core** - Auth.js core providers
- **React** - Frontend framework
- **Vite** - Build tool

## Skills

### `/setup-google-auth`

Executes complete setup for Google OAuth authentication.

**Actions:**
- Verify and install required libraries (@convex-dev/auth, @auth/core)
- Verify authentication configuration files (auth.ts, auth.config.ts, schema.ts, http.ts)
- Verify frontend configuration (ConvexAuthProvider)
- Verify environment variables and provide setup guidance
- Guide through Convex dashboard configuration
- Verify operation and test

**When to use:**
- Initial project setup
- Adding authentication functionality
- Verifying configuration correctness

### `/add-auth-provider`

Adds authentication providers other than Google (GitHub, Apple, Microsoft, etc.).

**Actions:**
- Select provider to add
- Add provider to auth.ts
- Update auth.config.ts if needed
- Guide through environment variable setup
- Add sign-in button to frontend
- Guide through OAuth app creation on provider side
- Verify operation and test

**Supported Providers:**
- OAuth: Google, GitHub, Apple, Microsoft, Discord, Twitter, etc.
- Email/Password: Custom implementation
- Magic Link: Passwordless authentication via email

**When to use:**
- Providing multiple authentication methods
- Adding new provider to existing authentication

### `/debug-auth`

Diagnoses and resolves authentication-related issues.

**Actions:**
- Complete authentication configuration verification
- Create debug queries (currentUser, listAuthSessions)
- Verify environment variables (including CONVEX_SITE_URL)
- Verify frontend configuration
- Check Convex dashboard logs
- Execute common issues checklist
- Provide solutions based on issues found

**Common Issues Addressed:**
- Redirect URI mismatch
- Authentication provider not configured
- User not authenticated (frontend)
- Session not persisting

**When to use:**
- Authentication not working properly
- Users unable to sign in
- Session issues occurring
- OAuth configuration errors

## Installation

### Option 1: Project-Specific (Recommended)

Copy skills to individual projects for project-specific customization:

```bash
# Navigate to your project
cd /path/to/your-project

# Create .claude/commands directory
mkdir -p .claude/commands

# Copy skill files
cp ~/claude-skills-templates/convex-auth/*.md .claude/commands/

# Verify
ls -la .claude/commands/
```

### Option 2: Global Skills

Install skills globally for use across all projects:

```bash
# Create global Claude commands directory
mkdir -p ~/.claude/commands

# Copy skill files
cp ~/claude-skills-templates/convex-auth/*.md ~/.claude/commands/

# Verify
ls -la ~/.claude/commands/
```

### Option 3: Symbolic Link

Use symbolic links for automatic updates (advanced):

```bash
# Navigate to your project
cd /path/to/your-project

# Create .claude directory
mkdir -p .claude

# Create symbolic link
ln -s ~/claude-skills-templates/convex-auth .claude/commands

# Verify
ls -la .claude/commands/
```

## Usage

After installation, invoke skills in Claude Code:

```
/setup-google-auth
/add-auth-provider
/debug-auth
```

Each skill executes tasks step by step, performing necessary checks and fixes. When issues are found, specific solutions are provided.

## Project Structure

Your Convex authentication project should have this structure:

```
project/
├── src/
│   ├── main.tsx          # ConvexAuthProvider setup
│   └── App.tsx           # Authentication UI
├── convex/
│   ├── auth.ts           # Provider configuration
│   ├── auth.config.ts    # OAuth callback config
│   ├── schema.ts         # Database schema with authTables
│   ├── http.ts           # HTTP routes for OAuth
│   └── _generated/       # Auto-generated types
├── .env.local            # VITE_CONVEX_URL, CONVEX_DEPLOYMENT
└── .claude/
    └── commands/         # Skills installed here
        ├── setup-google-auth.md
        ├── add-auth-provider.md
        └── debug-auth.md
```

## Required Configuration Files

### `convex/auth.ts`

```typescript
import Google from "@auth/core/providers/google";
import { convexAuth } from "@convex-dev/auth/server";

export const { auth, signIn, signOut, store, isAuthenticated } = convexAuth({
  providers: [Google],
});
```

### `convex/auth.config.ts`

```typescript
export default {
  providers: [
    {
      domain: process.env.CONVEX_SITE_URL,
      applicationID: "convex",
    },
  ],
};
```

### `convex/schema.ts`

```typescript
import { defineSchema } from "convex/server";
import { authTables } from "@convex-dev/auth/server";

const schema = defineSchema({
  ...authTables,
  // Your other tables here
});

export default schema;
```

### `convex/http.ts`

```typescript
import { httpRouter } from "convex/server";
import { auth } from "./auth";

const http = httpRouter();
auth.addHttpRoutes(http);

export default http;
```

## Environment Variables

### `.env.local` (Frontend)

```bash
VITE_CONVEX_URL=https://your-deployment.convex.cloud
CONVEX_DEPLOYMENT=dev:your-project-name
```

### Convex Dashboard (Backend)

Configure in Convex Dashboard → Settings → Environment Variables:

- `AUTH_GOOGLE_CLIENT_ID` - Google OAuth client ID
- `AUTH_GOOGLE_CLIENT_SECRET` - Google OAuth client secret
- `CONVEX_SITE_URL` - Your site URL for OAuth callbacks
- Additional provider credentials as needed

## Customization

After deploying skills to your project, you can customize them:

1. **File Paths** - Adjust if your project structure differs
2. **Environment Variables** - Modify variable names if needed
3. **Provider Examples** - Update examples to match your providers
4. **Debug Queries** - Customize queries to match your schema

## Updating Skills

To update skills across projects:

```bash
# Update template repository
cd ~/claude-skills-templates/convex-auth
# Make changes to skill files
git add .
git commit -m "Update: improved setup-google-auth skill"

# Deploy to projects
cp ~/claude-skills-templates/convex-auth/*.md /path/to/project1/.claude/commands/
cp ~/claude-skills-templates/convex-auth/*.md /path/to/project2/.claude/commands/
```

## Troubleshooting

### Skills Not Recognized

```bash
# Check .claude/commands directory exists
ls -la .claude/commands/

# Verify file permissions
chmod 644 .claude/commands/*.md

# Restart Claude Code
```

### Skills Not Working Correctly

1. Verify file paths match your project structure
2. Check environment variables are correctly named
3. Ensure code blocks in skills are properly formatted

## Contributing

To contribute improvements:

1. Fork this repository
2. Create your feature branch
3. Make changes to skill files
4. Test skills in a real project
5. Submit a pull request

## License

MIT License - Feel free to use and modify for your projects.

## Support

For issues or questions:
- Review skill file contents for detailed instructions
- Check Convex documentation: https://docs.convex.dev
- Review @convex-dev/auth documentation

## Version History

- **v1.0.0** (2026-01-30)
  - Initial release
  - setup-google-auth skill
  - add-auth-provider skill
  - debug-auth skill
  - Support for auth.config.ts configuration
