# Debug Convex Authentication

Debug and resolve Convex authentication issues.

## Tasks

1. **Check Current State**
   - Check if `convex/debug.ts` exists
   - If not, create debug queries

2. **Verify Authentication Configuration**
   - Check `convex/auth.ts` configuration:
     - Verify providers are correctly imported
     - Verify `convexAuth` is correctly exported
   - Check `convex/auth.config.ts`:
     - Verify file exists with provider configuration
     - Verify `CONVEX_SITE_URL` is referenced correctly
     - Expected structure:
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
   - Check `convex/http.ts`:
     - Verify `auth.addHttpRoutes(http)` is called

3. **Verify Environment Variables**
   - Check environment variables in Convex dashboard:
     ```bash
     npx convex dashboard
     ```
   - Verify required variables are set:
     - `AUTH_GOOGLE_CLIENT_ID`
     - `AUTH_GOOGLE_CLIENT_SECRET`
     - `CONVEX_SITE_URL` (for auth.config.ts)
     - Other provider environment variables

4. **Verify Frontend Configuration**
   - Check `src/main.tsx`:
     - Verify `ConvexAuthProvider` is correctly configured
     - Verify `VITE_CONVEX_URL` is loaded correctly
   - Check browser console for errors

5. **Create Debug Queries**
   - Add debug queries to `convex/debug.ts`:
     ```typescript
     import { query } from "./_generated/server";
     import { auth } from "./auth";

     export const currentUser = query({
       args: {},
       handler: async (ctx) => {
         const userId = await auth.getUserId(ctx);
         if (!userId) return null;
         return await ctx.db.get(userId);
       },
     });

     export const listAuthSessions = query({
       args: {},
       handler: async (ctx) => {
         return await ctx.db.query("authSessions").collect();
       },
     });
     ```

6. **Check Common Issues**
   - [ ] Convex dev server is running (`npx convex dev`)
   - [ ] Frontend server is running (`npm run dev`)
   - [ ] `VITE_CONVEX_URL` in `.env.local` is correct
   - [ ] Redirect URL in Google OAuth settings is correct
   - [ ] Browser cookies are enabled
   - [ ] No CORS errors

7. **Check Logs**
   - Check Convex dashboard logs:
     ```bash
     npx convex dashboard
     ```
   - Check authentication-related errors in Logs → Function Logs
   - Check API calls in browser network tab

8. **Run Tests**
   - Test authentication flow step by step:
     1. Click sign-in button
     2. Google authentication screen appears
     3. Authentication state updates after redirect
     4. Content in `Authenticated` component is displayed

9. **Propose Solutions**
   - Provide specific solutions based on error messages
   - Execute code fixes if needed
   - Guide through configuration fix procedures

## Common Issues and Solutions

### "Redirect URI mismatch"
- Check redirect URL in Google Cloud Console OAuth settings
- Use exact URL provided by Convex

### "Authentication provider not configured"
- Check environment variables are set in Convex dashboard
- Verify variable names are correct (e.g., `AUTH_GOOGLE_CLIENT_ID`)

### "User not authenticated" (Frontend)
- Check browser cookies are enabled
- Verify `ConvexAuthProvider` is correctly wrapping app
- Verify Convex URL is correct

### Session not persisting
- Check browser cookie settings
- Verify HTTPS is used (production environment)
- Check Samesite cookie settings

## Debug Checklist

- [ ] `npx convex dev` starts successfully
- [ ] `npm run dev` starts successfully
- [ ] No errors in browser console
- [ ] No errors in Convex dashboard logs
- [ ] Environment variables are correctly set
- [ ] OAuth redirect URL is correct
- [ ] Authentication flow completes
- [ ] User information can be retrieved
