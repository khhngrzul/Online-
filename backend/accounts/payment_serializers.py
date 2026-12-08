from rest_framework import serializers

from .models import TuitionBalance


class TuitionBalanceSerializer(serializers.ModelSerializer):
    remaining_amount = serializers.DecimalField(
        max_digits=12,
        decimal_places=2,
        read_only=True,
    )
    semester_label = serializers.CharField(
        source='get_semester_display',
        read_only=True,
    )

    class Meta:
        model = TuitionBalance
        fields = (
            'id',
            'academic_year',
            'semester',
            'semester_label',
            'total_amount',
            'paid_amount',
            'remaining_amount',
            'due_date',
            'note',
            'updated_at',
        )
