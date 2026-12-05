import Round2uBatch0823Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0823G144 : Budget r0823Packed 823 r0823Den 2304 16 1 := by decide +kernel
private theorem r0823G145 : Budget r0823Packed 823 r0823Den 2320 16 1 := by decide +kernel
private theorem r0823G146 : Budget r0823Packed 823 r0823Den 2336 16 1 := by decide +kernel
private theorem r0823G147 : Budget r0823Packed 823 r0823Den 2352 16 1 := by decide +kernel
private theorem r0823G148 : Budget r0823Packed 823 r0823Den 2368 16 1 := by decide +kernel
private theorem r0823G149 : Budget r0823Packed 823 r0823Den 2384 16 1 := by decide +kernel
private theorem r0823G150 : Budget r0823Packed 823 r0823Den 2400 16 1 := by decide +kernel
private theorem r0823G151 : Budget r0823Packed 823 r0823Den 2416 16 1 := by decide +kernel
private theorem r0823G152 : Budget r0823Packed 823 r0823Den 2432 16 1 := by decide +kernel
private theorem r0823G153 : Budget r0823Packed 823 r0823Den 2448 16 1 := by decide +kernel
private theorem r0823G154 : Budget r0823Packed 823 r0823Den 2464 16 1 := by decide +kernel
private theorem r0823G155 : Budget r0823Packed 823 r0823Den 2480 16 1 := by decide +kernel
private theorem r0823G156 : Budget r0823Packed 823 r0823Den 2496 16 1 := by decide +kernel
private theorem r0823G157 : Budget r0823Packed 823 r0823Den 2512 16 1 := by decide +kernel
private theorem r0823G158 : Budget r0823Packed 823 r0823Den 2528 16 1 := by decide +kernel
private theorem r0823G159 : Budget r0823Packed 823 r0823Den 2544 16 1 := by decide +kernel
private theorem r0823G160 : Budget r0823Packed 823 r0823Den 2560 16 1 := by decide +kernel
private theorem r0823G161 : Budget r0823Packed 823 r0823Den 2576 16 1 := by decide +kernel
private theorem r0823G162 : Budget r0823Packed 823 r0823Den 2592 16 1 := by decide +kernel
private theorem r0823G163 : Budget r0823Packed 823 r0823Den 2608 16 1 := by decide +kernel
private theorem r0823G164 : Budget r0823Packed 823 r0823Den 2624 16 1 := by decide +kernel
private theorem r0823G165 : Budget r0823Packed 823 r0823Den 2640 16 1 := by decide +kernel
private theorem r0823G166 : Budget r0823Packed 823 r0823Den 2656 16 1 := by decide +kernel
private theorem r0823G167 : Budget r0823Packed 823 r0823Den 2672 16 1 := by decide +kernel
private theorem r0823G168 : Budget r0823Packed 823 r0823Den 2688 16 1 := by decide +kernel
private theorem r0823G169 : Budget r0823Packed 823 r0823Den 2704 4 0 := by decide +kernel
private theorem r0823S2304N32 : Budget r0823Packed 823 r0823Den 2304 32 2 := @join r0823Packed 823 r0823Den 2304 16 16 1 1 r0823G144 r0823G145
private theorem r0823S2336N32 : Budget r0823Packed 823 r0823Den 2336 32 2 := @join r0823Packed 823 r0823Den 2336 16 16 1 1 r0823G146 r0823G147
private theorem r0823S2368N32 : Budget r0823Packed 823 r0823Den 2368 32 2 := @join r0823Packed 823 r0823Den 2368 16 16 1 1 r0823G148 r0823G149
private theorem r0823S2400N32 : Budget r0823Packed 823 r0823Den 2400 32 2 := @join r0823Packed 823 r0823Den 2400 16 16 1 1 r0823G150 r0823G151
private theorem r0823S2432N32 : Budget r0823Packed 823 r0823Den 2432 32 2 := @join r0823Packed 823 r0823Den 2432 16 16 1 1 r0823G152 r0823G153
private theorem r0823S2464N32 : Budget r0823Packed 823 r0823Den 2464 32 2 := @join r0823Packed 823 r0823Den 2464 16 16 1 1 r0823G154 r0823G155
private theorem r0823S2496N32 : Budget r0823Packed 823 r0823Den 2496 32 2 := @join r0823Packed 823 r0823Den 2496 16 16 1 1 r0823G156 r0823G157
private theorem r0823S2528N32 : Budget r0823Packed 823 r0823Den 2528 32 2 := @join r0823Packed 823 r0823Den 2528 16 16 1 1 r0823G158 r0823G159
private theorem r0823S2560N32 : Budget r0823Packed 823 r0823Den 2560 32 2 := @join r0823Packed 823 r0823Den 2560 16 16 1 1 r0823G160 r0823G161
private theorem r0823S2592N32 : Budget r0823Packed 823 r0823Den 2592 32 2 := @join r0823Packed 823 r0823Den 2592 16 16 1 1 r0823G162 r0823G163
private theorem r0823S2624N32 : Budget r0823Packed 823 r0823Den 2624 32 2 := @join r0823Packed 823 r0823Den 2624 16 16 1 1 r0823G164 r0823G165
private theorem r0823S2656N32 : Budget r0823Packed 823 r0823Den 2656 32 2 := @join r0823Packed 823 r0823Den 2656 16 16 1 1 r0823G166 r0823G167
private theorem r0823S2688N20 : Budget r0823Packed 823 r0823Den 2688 20 1 := @join r0823Packed 823 r0823Den 2688 16 4 1 0 r0823G168 r0823G169
private theorem r0823S2304N64 : Budget r0823Packed 823 r0823Den 2304 64 4 := @join r0823Packed 823 r0823Den 2304 32 32 2 2 r0823S2304N32 r0823S2336N32
private theorem r0823S2368N64 : Budget r0823Packed 823 r0823Den 2368 64 4 := @join r0823Packed 823 r0823Den 2368 32 32 2 2 r0823S2368N32 r0823S2400N32
private theorem r0823S2432N64 : Budget r0823Packed 823 r0823Den 2432 64 4 := @join r0823Packed 823 r0823Den 2432 32 32 2 2 r0823S2432N32 r0823S2464N32
private theorem r0823S2496N64 : Budget r0823Packed 823 r0823Den 2496 64 4 := @join r0823Packed 823 r0823Den 2496 32 32 2 2 r0823S2496N32 r0823S2528N32
private theorem r0823S2560N64 : Budget r0823Packed 823 r0823Den 2560 64 4 := @join r0823Packed 823 r0823Den 2560 32 32 2 2 r0823S2560N32 r0823S2592N32
private theorem r0823S2624N64 : Budget r0823Packed 823 r0823Den 2624 64 4 := @join r0823Packed 823 r0823Den 2624 32 32 2 2 r0823S2624N32 r0823S2656N32
private theorem r0823S2304N128 : Budget r0823Packed 823 r0823Den 2304 128 8 := @join r0823Packed 823 r0823Den 2304 64 64 4 4 r0823S2304N64 r0823S2368N64
private theorem r0823S2432N128 : Budget r0823Packed 823 r0823Den 2432 128 8 := @join r0823Packed 823 r0823Den 2432 64 64 4 4 r0823S2432N64 r0823S2496N64
private theorem r0823S2560N128 : Budget r0823Packed 823 r0823Den 2560 128 8 := @join r0823Packed 823 r0823Den 2560 64 64 4 4 r0823S2560N64 r0823S2624N64
private theorem r0823S2304N256 : Budget r0823Packed 823 r0823Den 2304 256 16 := @join r0823Packed 823 r0823Den 2304 128 128 8 8 r0823S2304N128 r0823S2432N128
private theorem r0823S2560N148 : Budget r0823Packed 823 r0823Den 2560 148 9 := @join r0823Packed 823 r0823Den 2560 128 20 8 1 r0823S2560N128 r0823S2688N20
private theorem r0823S2304N404 : Budget r0823Packed 823 r0823Den 2304 404 25 := @join r0823Packed 823 r0823Den 2304 256 148 16 9 r0823S2304N256 r0823S2560N148
theorem r0823Part3 : Budget r0823Packed 823 r0823Den 2304 404 25 := r0823S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
