import { useState, useEffect } from 'react';
import { apiClient } from '@/integrations/api/client';
import { showError, showSuccess } from '@/utils/toast';
import { User, Users } from '@/types';

interface UseAuthProps {
  initialUsers: Users; // Still needed for initial setup, but will be replaced by DB fetch
}

export const useAuth = ({ initialUsers }: UseAuthProps) => {
  const [currentUser, setCurrentUser] = useState<{ username: string; details: User } | null>(null);
  const [users, setUsers] = useState<Users>(initialUsers); // Will be populated from DB

  // Helper function to transform profile data to User format
  const transformProfileToUser = (profile: any): User => {
    return {
      id: profile.id,
      username: profile.username,
      first_name: profile.first_name,
      last_name: profile.last_name,
      name: `${profile.civility || ''} ${profile.first_name || ''} ${profile.last_name || ''}`.trim(),
      civility: profile.civility,
      email: profile.email,
      position: profile.service,
      role: profile.role,
      pin: profile.pin,
      added_permissions: Array.isArray(profile.added_permissions) ? profile.added_permissions : (profile.added_permissions ? JSON.parse(profile.added_permissions) : []),
      removed_permissions: Array.isArray(profile.removed_permissions) ? profile.removed_permissions : (profile.removed_permissions ? JSON.parse(profile.removed_permissions) : []),
    };
  };

  // Function to fetch all profiles from API
  const fetchAllProfiles = async () => {
    try {
      const profilesData = await apiClient.getProfiles();

      const fetchedUsers: Users = {};
      profilesData?.forEach((profile: any) => {
        fetchedUsers[profile.username] = transformProfileToUser(profile);
      });
      setUsers(fetchedUsers);
      return fetchedUsers;
    } catch (error: any) {
      console.error("Error fetching all profiles:", error.message);
      return {};
    }
  };

  // Effect to handle initial load and check for existing session
  useEffect(() => {
    // Check if there's a stored token and validate it
    const checkSession = async () => {
      const token = localStorage.getItem('auth_token');
      const userId = localStorage.getItem('user_id');
      
      if (!token || !userId) {
        setCurrentUser(null);
        return;
      }

      // Set token in API client
      apiClient.setToken(token);

      try {
        // Fetch the user's profile to restore session
        const profile = await apiClient.getProfile(userId);
        const fullUser = transformProfileToUser(profile);
        setCurrentUser({ username: profile.username, details: fullUser });
        setUsers(prev => ({ ...prev, [profile.username]: fullUser }));
        await fetchAllProfiles();
      } catch (error: any) {
        console.log("Session validation failed, clearing old session data:", error.message);
        // Token is invalid or user doesn't exist (e.g., old Supabase UUID), clear everything
        localStorage.removeItem('auth_token');
        localStorage.removeItem('user_id');
        apiClient.setToken(null);
        setCurrentUser(null);
        // Don't show error toast for session validation failures - user just needs to log in
      }
    };

    checkSession();
  }, []);

  const handleLogin = async (email: string, pass: string): Promise<boolean> => {
    try {
      const { user, token } = await apiClient.signIn(email, pass);

      if (!user || !token) throw new Error("Aucun utilisateur retourné");

      // Store user ID for session restoration
      localStorage.setItem('user_id', user.id.toString());

      // Fetch full profile using the user ID
      const profile = await apiClient.getProfile(user.id.toString());

      const fullUser = transformProfileToUser(profile);
      setCurrentUser({ username: profile.username, details: fullUser });
      setUsers(prev => ({ ...prev, [profile.username]: fullUser }));
      showSuccess("Connexion réussie !");
      await fetchAllProfiles();
      return true;
    } catch (error: any) {
      showError(error.message || "Erreur lors de la connexion.");
      return false;
    }
  };

  const handleLogout = async () => {
    try {
      await apiClient.signOut();
      setCurrentUser(null);
      localStorage.removeItem('user_id');
      showSuccess("Déconnexion réussie.");
    } catch (error: any) {
      showError(error.message || "Erreur lors de la déconnexion.");
      // Déconnexion locale même en cas d'erreur
      setCurrentUser(null);
      localStorage.removeItem('user_id');
      apiClient.setToken(null);
    }
  };

  const updatePassword = async (newPassword: string): Promise<boolean> => {
    try {
      await apiClient.updatePassword(newPassword);
      showSuccess("Mot de passe mis à jour avec succès.");
      return true;
    } catch (error: any) {
      showError(error.message || "Erreur lors de la mise à jour du mot de passe.");
      return false;
    }
  };

  return {
    currentUser,
    users,
    setUsers,
    handleLogin,
    handleLogout,
    setCurrentUser,
    updatePassword,
    fetchAllProfiles, // Expose fetchAllProfiles for other components if needed
  };
};