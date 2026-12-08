# frozen_string_literal: true

Pagy::OPTIONS[:limit] = 12 # items per page - multiple of 2 and 3
Pagy::OPTIONS[:slots] = 9  # nav bar links
# Raise on out-of-range pages so ApplicationController#pagy can serve the last page instead
Pagy::OPTIONS[:raise_range_error] = true
