# Setup Google OAuth Authentication

Execute setup procedures and configure Google OAuth authentication.

## Tasks

1. **Verify Convex Auth Library**
   - Check if `@convex-dev/auth` is installed
   - If not, run `npm install @convex-dev/auth @auth/core`

2. **Verify Authentication Configuration Files**
   - Check that `convex/auth.ts` exists and Google provider is configured
   - Verify required exports (auth, signIn, signOut, store, isAuthenticated) are present
   - Check that `convex/auth.config.ts` exists with provider configuration:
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
   - If file doesn't exist, create it with the configuration above

3. **Verify Schema**
   - Check that `authTables` is imported in `convex/schema.ts`
   - Verify authentication tables are included in schema

4. **Verify HTTP Routes**
   - Check that `auth.addHttpRoutes(http)` is called in `convex/http.ts`

5. **Verify Frontend Configuration**
   - Check that `ConvexAuthProvider` is configured in `src/main.tsx`
   - Verify Convex client is properly initialized

6. **Verify Environment Variables**
   - Check that `VITE_CONVEX_URL` is set in `.env.local`
   - Check that `CONVEX_DEPLOYMENT` is set
   - Note: `CONVEX_SITE_URL` is used in `auth.config.ts` and should be set in Convex dashboard

7. **Google OAuth Configuration (Convex Dashboard)**
   - Guide user through the following steps:
     1. Open Convex dashboard with `npx convex dashboard`
     2. Navigate to Settings → Environment Variables
     3. Configure Google OAuth credentials:
        - `AUTH_GOOGLE_CLIENT_ID`
        - `AUTH_GOOGLE_CLIENT_SECRET`
     4. Explain how to obtain credentials from Google Cloud Console

8. **Verify Operation**
   - Check that `npx convex dev` starts successfully
   - Check that `npm run dev` starts frontend successfully
   - Test authentication flow in browser

## Important Notes

- Google OAuth credentials should be configured in Convex dashboard, not in `.env.local`
- OAuth callback redirect URL is configured automatically
- Development environment: Redirect from `http://localhost:5173`
- Production environment: Update redirect URL after deployment
