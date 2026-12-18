public class CustomActionClick {
    static Integer desktopClicks;
    static Integer mobileClicks;
   	static Long timeRangeStart;
    
    public static void getCount(){
        Map<String, Integer> CustomClickAction = new Map<String, Integer>();
        String response = '{"paging":{"start":0,"count":10,"links":[]},"elements":[{"pageStatisticsByIndustryV2":[],"pageStatisticsBySeniority":[],"organization":"urn:li:organization:6456268","pageStatisticsByGeoCountry":[],"pageStatisticsByTargetedContent":[],"totalPageStatistics":{"clicks":{"mobileCustomButtonClickCounts":[{"clicks":2}],"desktopCustomButtonClickCounts":[{"clicks":0}]},"views":{"mobileProductsPageViews":{"pageViews":0,"uniquePageViews":0},"allDesktopPageViews":{"pageViews":217,"uniquePageViews":112},"insightsPageViews":{"pageViews":0,"uniquePageViews":0},"mobileAboutPageViews":{"pageViews":28,"uniquePageViews":16},"allMobilePageViews":{"pageViews":418,"uniquePageViews":159},"productsPageViews":{"pageViews":0,"uniquePageViews":0},"desktopProductsPageViews":{"pageViews":0,"uniquePageViews":0},"jobsPageViews":{"pageViews":28,"uniquePageViews":21},"peoplePageViews":{"pageViews":65,"uniquePageViews":0},"overviewPageViews":{"pageViews":487,"uniquePageViews":262},"mobileOverviewPageViews":{"pageViews":344,"uniquePageViews":159},"lifeAtPageViews":{"pageViews":0,"uniquePageViews":0},"desktopOverviewPageViews":{"pageViews":143,"uniquePageViews":109},"mobileCareersPageViews":{"pageViews":21,"uniquePageViews":15},"allPageViews":{"pageViews":635,"uniquePageViews":265},"careersPageViews":{"pageViews":28,"uniquePageViews":21},"mobileJobsPageViews":{"pageViews":21,"uniquePageViews":15},"mobileLifeAtPageViews":{"pageViews":0,"uniquePageViews":0},"desktopJobsPageViews":{"pageViews":7,"uniquePageViews":6},"desktopPeoplePageViews":{"pageViews":40,"uniquePageViews":42},"aboutPageViews":{"pageViews":55,"uniquePageViews":22},"desktopAboutPageViews":{"pageViews":27,"uniquePageViews":22},"mobilePeoplePageViews":{"pageViews":25,"uniquePageViews":15},"desktopCareersPageViews":{"pageViews":7,"uniquePageViews":6},"desktopInsightsPageViews":{"pageViews":0,"uniquePageViews":0},"desktopLifeAtPageViews":{"pageViews":0,"uniquePageViews":0},"mobileInsightsPageViews":{"pageViews":0,"uniquePageViews":0}}},"pageStatisticsByStaffCountRange":[],"pageStatisticsByFunction":[],"pageStatisticsByGeo":[],"timeRange":{"start":1707004800000,"end":1709251200000}},{"pageStatisticsByIndustryV2":[],"pageStatisticsBySeniority":[],"organization":"urn:li:organization:6456268","pageStatisticsByGeoCountry":[],"pageStatisticsByTargetedContent":[],"totalPageStatistics":{"clicks":{"mobileCustomButtonClickCounts":[{"clicks":0}],"desktopCustomButtonClickCounts":[{"clicks":0}]},"views":{"mobileProductsPageViews":{"pageViews":0,"uniquePageViews":0},"allDesktopPageViews":{"pageViews":10,"uniquePageViews":7},"insightsPageViews":{"pageViews":0,"uniquePageViews":0},"mobileAboutPageViews":{"pageViews":1,"uniquePageViews":1},"allMobilePageViews":{"pageViews":28,"uniquePageViews":11},"productsPageViews":{"pageViews":0,"uniquePageViews":0},"desktopProductsPageViews":{"pageViews":0,"uniquePageViews":0},"jobsPageViews":{"pageViews":1,"uniquePageViews":1},"peoplePageViews":{"pageViews":7,"uniquePageViews":0},"overviewPageViews":{"pageViews":26,"uniquePageViews":18},"mobileOverviewPageViews":{"pageViews":19,"uniquePageViews":11},"lifeAtPageViews":{"pageViews":0,"uniquePageViews":0},"desktopOverviewPageViews":{"pageViews":7,"uniquePageViews":7},"mobileCareersPageViews":{"pageViews":1,"uniquePageViews":1},"allPageViews":{"pageViews":38,"uniquePageViews":18},"careersPageViews":{"pageViews":1,"uniquePageViews":1},"mobileJobsPageViews":{"pageViews":1,"uniquePageViews":1},"mobileLifeAtPageViews":{"pageViews":0,"uniquePageViews":0},"desktopJobsPageViews":{"pageViews":0,"uniquePageViews":0},"desktopPeoplePageViews":{"pageViews":0,"uniquePageViews":0},"aboutPageViews":{"pageViews":4,"uniquePageViews":3},"desktopAboutPageViews":{"pageViews":3,"uniquePageViews":3},"mobilePeoplePageViews":{"pageViews":7,"uniquePageViews":3},"desktopCareersPageViews":{"pageViews":0,"uniquePageViews":0},"desktopInsightsPageViews":{"pageViews":0,"uniquePageViews":0},"desktopLifeAtPageViews":{"pageViews":0,"uniquePageViews":0},"mobileInsightsPageViews":{"pageViews":0,"uniquePageViews":0}}},"pageStatisticsByStaffCountRange":[],"pageStatisticsByFunction":[],"pageStatisticsByGeo":[],"timeRange":{"start":1709251200000,"end":1709510400000}}]}';
        Map<String, Object> parsedJson = (Map<String, Object>) JSON.deserializeUntyped(response);
        
        List<Object> elements = (List<Object>) parsedJson.get('elements');
        
        for (Object element : elements) {
            Map<String, Object> elementMap = (Map<String, Object>) element;
            
            Map<String, Object> totalPageStatistics = (Map<String, Object>) elementMap.get('totalPageStatistics');
            
            // Extract timeRange start
            timeRangeStart = (Long) ((Map<String, Object>) elementMap.get('timeRange')).get('start');
            System.debug('timeRangeStart: ' + timeRangeStart);
           	Date dd = DateConversion.convertMillisecondsToDate(timeRangeStart);
            Datetime dt = Datetime.newInstance(dd.year(),dd.month(),dd.day());
            String month = dt.format('MMMM');
            
            
            
            // Extract clicks desktopCustomButtonClickCounts
            List<Object> desktopButtonClickCounts = (List<Object>) ((Map<String, Object>) totalPageStatistics.get('clicks')).get('desktopCustomButtonClickCounts');
            if (desktopButtonClickCounts != null && !desktopButtonClickCounts.isEmpty()) {
                desktopClicks = (Integer) ((Map<String, Object>) desktopButtonClickCounts[0]).get('clicks');
                System.debug('Desktop Clicks: ' + desktopClicks);
                
            }
            
            // Extract clicks mobileCustomButtonClickCounts
            List<Object> mobileButtonClickCounts = (List<Object>) ((Map<String, Object>) totalPageStatistics.get('clicks')).get('mobileCustomButtonClickCounts');
            if (mobileButtonClickCounts != null && !mobileButtonClickCounts.isEmpty()) {
                mobileClicks = (Integer) ((Map<String, Object>) mobileButtonClickCounts[0]).get('clicks');
                System.debug('Mobile Clicks: ' + mobileClicks);
                integer TotalCustomAction = desktopClicks + mobileClicks;
            	CustomClickAction.put(month, TotalCustomAction);    
            }
        }
        System.debug('CustomClickAction ::::> '+CustomClickAction);
    }
}