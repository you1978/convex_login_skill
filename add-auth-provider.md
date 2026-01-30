# Add Authentication Provider

Add a new authentication provider (GitHub, Apple, Email/Password, etc.) to Convex Auth.

## Tasks

1. **Select Provider**
   - Confirm which provider the user wants to add
   - Available providers: GitHub, Apple, Email/Password, Microsoft, etc.

2. **Install Required Packages**
   - Check if `@auth/core` is already installed
   - If not, run `npm install @auth/core`

3. **Update auth.ts**
   - Open `convex/auth.ts`
   - Import the new provider:
     ```typescript
     import Google from "@auth/core/providers/google";
     import GitHub from "@auth/core/providers/github";
     // or other provider
     ```
   - Add to `providers` array:
     ```typescript
     export const { auth, signIn, signOut, store, isAuthenticated } = convexAuth({
       providers: [Google, GitHub],
     });
     ```

3.5. **Update auth.config.ts (if needed)**
   - Open `convex/auth.config.ts`
   - Verify provider configuration exists:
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
   - This file configures the OAuth callback handling
   - Typically no changes needed unless using custom domain

4. **Configure Environment Variables (Convex Dashboard)**
   - Guide user:
     1. Open dashboard with `npx convex dashboard`
     2. Navigate to Settings → Environment Variables
     3. Add environment variables for the provider:
        - GitHub: `AUTH_GITHUB_CLIENT_ID`, `AUTH_GITHUB_CLIENT_SECRET`
        - Apple: `AUTH_APPLE_CLIENT_ID`, `AUTH_APPLE_CLIENT_SECRET`
        - etc.

5. **Update Frontend**
   - Open `src/App.tsx`
   - Add new sign-in button:
     ```typescript
     <button onClick={() => void signIn("github")}>
       Sign in with GitHub
     </button>
     ```

6. **Configure OAuth (Provider Side)**
   - Guide user through OAuth app creation for each provider
   - GitHub example:
     1. GitHub Settings → Developer settings → OAuth Apps
     2. New OAuth App
     3. Authorization callback URL: URL provided by Convex

7. **Verify Operation**
   - Restart `npx convex dev`
   - Test sign-in with new provider in browser
   - Verify authentication flow completes successfully

## Supported Providers

- **OAuth**: Google, GitHub, Apple, Microsoft, Discord, Twitter, etc.
- **Email/Password**: Requires custom implementation
- **Magic Link**: Passwordless authentication via email

## Important Notes

- Recommended to create separate OAuth apps for development and production environments
- Ensure redirect URLs are correctly configured for each environment
- Manage environment variables in Convex dashboard, never hardcode in source
