import Round2uBatch2511Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2511G144 : Budget r2511Packed 2511 r2511Den 2304 16 1 := by decide +kernel
private theorem r2511G145 : Budget r2511Packed 2511 r2511Den 2320 16 1 := by decide +kernel
private theorem r2511G146 : Budget r2511Packed 2511 r2511Den 2336 16 1 := by decide +kernel
private theorem r2511G147 : Budget r2511Packed 2511 r2511Den 2352 16 1 := by decide +kernel
private theorem r2511G148 : Budget r2511Packed 2511 r2511Den 2368 16 1 := by decide +kernel
private theorem r2511G149 : Budget r2511Packed 2511 r2511Den 2384 16 45 := by decide +kernel
private theorem r2511G150 : Budget r2511Packed 2511 r2511Den 2400 16 31 := by decide +kernel
private theorem r2511G151 : Budget r2511Packed 2511 r2511Den 2416 16 47 := by decide +kernel
private theorem r2511G152 : Budget r2511Packed 2511 r2511Den 2432 16 19 := by decide +kernel
private theorem r2511G153 : Budget r2511Packed 2511 r2511Den 2448 16 20 := by decide +kernel
private theorem r2511G154 : Budget r2511Packed 2511 r2511Den 2464 16 26 := by decide +kernel
private theorem r2511G155 : Budget r2511Packed 2511 r2511Den 2480 16 49 := by decide +kernel
private theorem r2511G156 : Budget r2511Packed 2511 r2511Den 2496 16 80 := by decide +kernel
private theorem r2511G157 : Budget r2511Packed 2511 r2511Den 2512 16 28 := by decide +kernel
private theorem r2511G158 : Budget r2511Packed 2511 r2511Den 2528 16 30 := by decide +kernel
private theorem r2511G159 : Budget r2511Packed 2511 r2511Den 2544 16 43 := by decide +kernel
private theorem r2511G160 : Budget r2511Packed 2511 r2511Den 2560 16 49 := by decide +kernel
private theorem r2511G161 : Budget r2511Packed 2511 r2511Den 2576 16 65 := by decide +kernel
private theorem r2511G162 : Budget r2511Packed 2511 r2511Den 2592 16 67 := by decide +kernel
private theorem r2511G163 : Budget r2511Packed 2511 r2511Den 2608 16 91 := by decide +kernel
private theorem r2511G164 : Budget r2511Packed 2511 r2511Den 2624 16 139 := by decide +kernel
private theorem r2511G165 : Budget r2511Packed 2511 r2511Den 2640 16 221 := by decide +kernel
private theorem r2511G166 : Budget r2511Packed 2511 r2511Den 2656 16 208 := by decide +kernel
private theorem r2511G167 : Budget r2511Packed 2511 r2511Den 2672 16 203 := by decide +kernel
private theorem r2511G168 : Budget r2511Packed 2511 r2511Den 2688 16 5 := by decide +kernel
private theorem r2511G169 : Budget r2511Packed 2511 r2511Den 2704 4 0 := by decide +kernel
private theorem r2511S2304N32 : Budget r2511Packed 2511 r2511Den 2304 32 2 := @join r2511Packed 2511 r2511Den 2304 16 16 1 1 r2511G144 r2511G145
private theorem r2511S2336N32 : Budget r2511Packed 2511 r2511Den 2336 32 2 := @join r2511Packed 2511 r2511Den 2336 16 16 1 1 r2511G146 r2511G147
private theorem r2511S2368N32 : Budget r2511Packed 2511 r2511Den 2368 32 46 := @join r2511Packed 2511 r2511Den 2368 16 16 1 45 r2511G148 r2511G149
private theorem r2511S2400N32 : Budget r2511Packed 2511 r2511Den 2400 32 78 := @join r2511Packed 2511 r2511Den 2400 16 16 31 47 r2511G150 r2511G151
private theorem r2511S2432N32 : Budget r2511Packed 2511 r2511Den 2432 32 39 := @join r2511Packed 2511 r2511Den 2432 16 16 19 20 r2511G152 r2511G153
private theorem r2511S2464N32 : Budget r2511Packed 2511 r2511Den 2464 32 75 := @join r2511Packed 2511 r2511Den 2464 16 16 26 49 r2511G154 r2511G155
private theorem r2511S2496N32 : Budget r2511Packed 2511 r2511Den 2496 32 108 := @join r2511Packed 2511 r2511Den 2496 16 16 80 28 r2511G156 r2511G157
private theorem r2511S2528N32 : Budget r2511Packed 2511 r2511Den 2528 32 73 := @join r2511Packed 2511 r2511Den 2528 16 16 30 43 r2511G158 r2511G159
private theorem r2511S2560N32 : Budget r2511Packed 2511 r2511Den 2560 32 114 := @join r2511Packed 2511 r2511Den 2560 16 16 49 65 r2511G160 r2511G161
private theorem r2511S2592N32 : Budget r2511Packed 2511 r2511Den 2592 32 158 := @join r2511Packed 2511 r2511Den 2592 16 16 67 91 r2511G162 r2511G163
private theorem r2511S2624N32 : Budget r2511Packed 2511 r2511Den 2624 32 360 := @join r2511Packed 2511 r2511Den 2624 16 16 139 221 r2511G164 r2511G165
private theorem r2511S2656N32 : Budget r2511Packed 2511 r2511Den 2656 32 411 := @join r2511Packed 2511 r2511Den 2656 16 16 208 203 r2511G166 r2511G167
private theorem r2511S2688N20 : Budget r2511Packed 2511 r2511Den 2688 20 5 := @join r2511Packed 2511 r2511Den 2688 16 4 5 0 r2511G168 r2511G169
private theorem r2511S2304N64 : Budget r2511Packed 2511 r2511Den 2304 64 4 := @join r2511Packed 2511 r2511Den 2304 32 32 2 2 r2511S2304N32 r2511S2336N32
private theorem r2511S2368N64 : Budget r2511Packed 2511 r2511Den 2368 64 124 := @join r2511Packed 2511 r2511Den 2368 32 32 46 78 r2511S2368N32 r2511S2400N32
private theorem r2511S2432N64 : Budget r2511Packed 2511 r2511Den 2432 64 114 := @join r2511Packed 2511 r2511Den 2432 32 32 39 75 r2511S2432N32 r2511S2464N32
private theorem r2511S2496N64 : Budget r2511Packed 2511 r2511Den 2496 64 181 := @join r2511Packed 2511 r2511Den 2496 32 32 108 73 r2511S2496N32 r2511S2528N32
private theorem r2511S2560N64 : Budget r2511Packed 2511 r2511Den 2560 64 272 := @join r2511Packed 2511 r2511Den 2560 32 32 114 158 r2511S2560N32 r2511S2592N32
private theorem r2511S2624N64 : Budget r2511Packed 2511 r2511Den 2624 64 771 := @join r2511Packed 2511 r2511Den 2624 32 32 360 411 r2511S2624N32 r2511S2656N32
private theorem r2511S2304N128 : Budget r2511Packed 2511 r2511Den 2304 128 128 := @join r2511Packed 2511 r2511Den 2304 64 64 4 124 r2511S2304N64 r2511S2368N64
private theorem r2511S2432N128 : Budget r2511Packed 2511 r2511Den 2432 128 295 := @join r2511Packed 2511 r2511Den 2432 64 64 114 181 r2511S2432N64 r2511S2496N64
private theorem r2511S2560N128 : Budget r2511Packed 2511 r2511Den 2560 128 1043 := @join r2511Packed 2511 r2511Den 2560 64 64 272 771 r2511S2560N64 r2511S2624N64
private theorem r2511S2304N256 : Budget r2511Packed 2511 r2511Den 2304 256 423 := @join r2511Packed 2511 r2511Den 2304 128 128 128 295 r2511S2304N128 r2511S2432N128
private theorem r2511S2560N148 : Budget r2511Packed 2511 r2511Den 2560 148 1048 := @join r2511Packed 2511 r2511Den 2560 128 20 1043 5 r2511S2560N128 r2511S2688N20
private theorem r2511S2304N404 : Budget r2511Packed 2511 r2511Den 2304 404 1471 := @join r2511Packed 2511 r2511Den 2304 256 148 423 1048 r2511S2304N256 r2511S2560N148
theorem r2511Part3 : Budget r2511Packed 2511 r2511Den 2304 404 1471 := r2511S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
