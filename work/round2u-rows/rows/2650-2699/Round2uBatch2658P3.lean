import Round2uBatch2658Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2658G144 : Budget r2658Packed 2658 r2658Den 2304 16 1 := by decide +kernel
private theorem r2658G145 : Budget r2658Packed 2658 r2658Den 2320 16 1 := by decide +kernel
private theorem r2658G146 : Budget r2658Packed 2658 r2658Den 2336 16 1 := by decide +kernel
private theorem r2658G147 : Budget r2658Packed 2658 r2658Den 2352 16 1 := by decide +kernel
private theorem r2658G148 : Budget r2658Packed 2658 r2658Den 2368 16 4 := by decide +kernel
private theorem r2658G149 : Budget r2658Packed 2658 r2658Den 2384 16 117 := by decide +kernel
private theorem r2658G150 : Budget r2658Packed 2658 r2658Den 2400 16 30 := by decide +kernel
private theorem r2658G151 : Budget r2658Packed 2658 r2658Den 2416 16 48 := by decide +kernel
private theorem r2658G152 : Budget r2658Packed 2658 r2658Den 2432 16 55 := by decide +kernel
private theorem r2658G153 : Budget r2658Packed 2658 r2658Den 2448 16 49 := by decide +kernel
private theorem r2658G154 : Budget r2658Packed 2658 r2658Den 2464 16 24 := by decide +kernel
private theorem r2658G155 : Budget r2658Packed 2658 r2658Den 2480 16 33 := by decide +kernel
private theorem r2658G156 : Budget r2658Packed 2658 r2658Den 2496 16 45 := by decide +kernel
private theorem r2658G157 : Budget r2658Packed 2658 r2658Den 2512 16 51 := by decide +kernel
private theorem r2658G158 : Budget r2658Packed 2658 r2658Den 2528 16 68 := by decide +kernel
private theorem r2658G159 : Budget r2658Packed 2658 r2658Den 2544 16 115 := by decide +kernel
private theorem r2658G160 : Budget r2658Packed 2658 r2658Den 2560 16 70 := by decide +kernel
private theorem r2658G161 : Budget r2658Packed 2658 r2658Den 2576 16 139 := by decide +kernel
private theorem r2658G162 : Budget r2658Packed 2658 r2658Den 2592 16 198 := by decide +kernel
private theorem r2658G163 : Budget r2658Packed 2658 r2658Den 2608 16 201 := by decide +kernel
private theorem r2658G164 : Budget r2658Packed 2658 r2658Den 2624 16 485 := by decide +kernel
private theorem r2658G165 : Budget r2658Packed 2658 r2658Den 2640 16 281 := by decide +kernel
private theorem r2658G166 : Budget r2658Packed 2658 r2658Den 2656 16 252 := by decide +kernel
private theorem r2658G167 : Budget r2658Packed 2658 r2658Den 2672 16 443 := by decide +kernel
private theorem r2658G168 : Budget r2658Packed 2658 r2658Den 2688 16 10 := by decide +kernel
private theorem r2658G169 : Budget r2658Packed 2658 r2658Den 2704 4 0 := by decide +kernel
private theorem r2658S2304N32 : Budget r2658Packed 2658 r2658Den 2304 32 2 := @join r2658Packed 2658 r2658Den 2304 16 16 1 1 r2658G144 r2658G145
private theorem r2658S2336N32 : Budget r2658Packed 2658 r2658Den 2336 32 2 := @join r2658Packed 2658 r2658Den 2336 16 16 1 1 r2658G146 r2658G147
private theorem r2658S2368N32 : Budget r2658Packed 2658 r2658Den 2368 32 121 := @join r2658Packed 2658 r2658Den 2368 16 16 4 117 r2658G148 r2658G149
private theorem r2658S2400N32 : Budget r2658Packed 2658 r2658Den 2400 32 78 := @join r2658Packed 2658 r2658Den 2400 16 16 30 48 r2658G150 r2658G151
private theorem r2658S2432N32 : Budget r2658Packed 2658 r2658Den 2432 32 104 := @join r2658Packed 2658 r2658Den 2432 16 16 55 49 r2658G152 r2658G153
private theorem r2658S2464N32 : Budget r2658Packed 2658 r2658Den 2464 32 57 := @join r2658Packed 2658 r2658Den 2464 16 16 24 33 r2658G154 r2658G155
private theorem r2658S2496N32 : Budget r2658Packed 2658 r2658Den 2496 32 96 := @join r2658Packed 2658 r2658Den 2496 16 16 45 51 r2658G156 r2658G157
private theorem r2658S2528N32 : Budget r2658Packed 2658 r2658Den 2528 32 183 := @join r2658Packed 2658 r2658Den 2528 16 16 68 115 r2658G158 r2658G159
private theorem r2658S2560N32 : Budget r2658Packed 2658 r2658Den 2560 32 209 := @join r2658Packed 2658 r2658Den 2560 16 16 70 139 r2658G160 r2658G161
private theorem r2658S2592N32 : Budget r2658Packed 2658 r2658Den 2592 32 399 := @join r2658Packed 2658 r2658Den 2592 16 16 198 201 r2658G162 r2658G163
private theorem r2658S2624N32 : Budget r2658Packed 2658 r2658Den 2624 32 766 := @join r2658Packed 2658 r2658Den 2624 16 16 485 281 r2658G164 r2658G165
private theorem r2658S2656N32 : Budget r2658Packed 2658 r2658Den 2656 32 695 := @join r2658Packed 2658 r2658Den 2656 16 16 252 443 r2658G166 r2658G167
private theorem r2658S2688N20 : Budget r2658Packed 2658 r2658Den 2688 20 10 := @join r2658Packed 2658 r2658Den 2688 16 4 10 0 r2658G168 r2658G169
private theorem r2658S2304N64 : Budget r2658Packed 2658 r2658Den 2304 64 4 := @join r2658Packed 2658 r2658Den 2304 32 32 2 2 r2658S2304N32 r2658S2336N32
private theorem r2658S2368N64 : Budget r2658Packed 2658 r2658Den 2368 64 199 := @join r2658Packed 2658 r2658Den 2368 32 32 121 78 r2658S2368N32 r2658S2400N32
private theorem r2658S2432N64 : Budget r2658Packed 2658 r2658Den 2432 64 161 := @join r2658Packed 2658 r2658Den 2432 32 32 104 57 r2658S2432N32 r2658S2464N32
private theorem r2658S2496N64 : Budget r2658Packed 2658 r2658Den 2496 64 279 := @join r2658Packed 2658 r2658Den 2496 32 32 96 183 r2658S2496N32 r2658S2528N32
private theorem r2658S2560N64 : Budget r2658Packed 2658 r2658Den 2560 64 608 := @join r2658Packed 2658 r2658Den 2560 32 32 209 399 r2658S2560N32 r2658S2592N32
private theorem r2658S2624N64 : Budget r2658Packed 2658 r2658Den 2624 64 1461 := @join r2658Packed 2658 r2658Den 2624 32 32 766 695 r2658S2624N32 r2658S2656N32
private theorem r2658S2304N128 : Budget r2658Packed 2658 r2658Den 2304 128 203 := @join r2658Packed 2658 r2658Den 2304 64 64 4 199 r2658S2304N64 r2658S2368N64
private theorem r2658S2432N128 : Budget r2658Packed 2658 r2658Den 2432 128 440 := @join r2658Packed 2658 r2658Den 2432 64 64 161 279 r2658S2432N64 r2658S2496N64
private theorem r2658S2560N128 : Budget r2658Packed 2658 r2658Den 2560 128 2069 := @join r2658Packed 2658 r2658Den 2560 64 64 608 1461 r2658S2560N64 r2658S2624N64
private theorem r2658S2304N256 : Budget r2658Packed 2658 r2658Den 2304 256 643 := @join r2658Packed 2658 r2658Den 2304 128 128 203 440 r2658S2304N128 r2658S2432N128
private theorem r2658S2560N148 : Budget r2658Packed 2658 r2658Den 2560 148 2079 := @join r2658Packed 2658 r2658Den 2560 128 20 2069 10 r2658S2560N128 r2658S2688N20
private theorem r2658S2304N404 : Budget r2658Packed 2658 r2658Den 2304 404 2722 := @join r2658Packed 2658 r2658Den 2304 256 148 643 2079 r2658S2304N256 r2658S2560N148
theorem r2658Part3 : Budget r2658Packed 2658 r2658Den 2304 404 2722 := r2658S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
