public class DemoClassasd {
	public static String normalizeSharepointFolderName(String name) {
        if (name == null) {
            return null;
        }
        name = name.trim()
                .replace('"','')
                .replace('*','')
                .replace(':','')
                .replace('<','')
                .replace('>','')
                .replace('?','')
                .replace('/','-')
                .replace('\\','-')
                .replace('|','-')
                .replace('_vti_', '_')
                .trim();

        while (name.startsWith('~')) {
            name = name.substring(1).trim();
        }
        name = abbreviateShpName(name, 255);
        while (name.endsWith('.')) {
            name = name.substring(0, name.length() - 1).trim();
        }
        return name;
    }

    public static String abbreviateShpName(String name, Integer maxLength) {
        final String placeholder = '[...]';

        maxLength = maxLength - placeholder.length();

        if (name == null || name.length() <= maxLength) {
            return name;
        }

        return name.substring(0, maxLength) + placeholder;
    }

}

/*

String TEST_ACCOUNT_FOLDER_NAME = DemoClassasd.normalizeSharepointFolderName('Test Account 123');

*/