trigger AccountTriggerGit on Account (before insert, before update) {
// new line for git pull
// for deature-development branch testing
    for (Account acc : Trigger.new) {

        // Validate Annual Revenue
        if (acc.AnnualRevenue != null && acc.AnnualRevenue < 0) {
            acc.AnnualRevenue.addError(
                'Annual Revenue cannot be negative.'
            );
        }

        // Set default Industry
        if (String.isBlank(acc.Industry)) {
            acc.Industry = 'Other';
        }

        // Set default Rating
        if (String.isBlank(acc.Rating)) {
            acc.Rating = 'Warm';
        }

        // Set Rating based on Annual Revenue
        if (acc.AnnualRevenue != null &&
            acc.AnnualRevenue >= 1000000) {

            acc.Rating = 'Hot';
        }

        // Validate Number of Employees
        if (acc.NumberOfEmployees != null &&
            acc.NumberOfEmployees < 0) {

            acc.NumberOfEmployees.addError(
                'Number of Employees cannot be negative.'
            );
        }
    }
}
