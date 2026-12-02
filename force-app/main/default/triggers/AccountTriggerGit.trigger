trigger AccountTriggerGit on Account (before insert, before update) {

    for (Account acc : Trigger.new) {

        // Validate Annual Revenue
        if (acc.AnnualRevenue != null &&
            acc.AnnualRevenue < 0) {

            acc.AnnualRevenue.addError(
                'Annual Revenue cannot be negative.'
            );
        }

        // Validate Number of Employees
        if (acc.NumberOfEmployees != null &&
            acc.NumberOfEmployees < 0) {

            acc.NumberOfEmployees.addError(
                'Number of Employees cannot be negative.'
            );
        }

        // Set default Industry
        if (String.isBlank(acc.Industry)) {
            acc.Industry = 'Other';
        }

        // Set Rating based on Annual Revenue
        if (acc.AnnualRevenue != null &&
            acc.AnnualRevenue >= 1000000) {

            acc.Rating = 'Hot';

        } else if (String.isBlank(acc.Rating)) {

            // Set default Rating only when Rating is empty
            acc.Rating = 'Warm';
        }
    }
}