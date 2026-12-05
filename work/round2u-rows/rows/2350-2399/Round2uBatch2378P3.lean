import Round2uBatch2378Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2378G144 : Budget r2378Packed 2378 r2378Den 2304 16 1 := by decide +kernel
private theorem r2378G145 : Budget r2378Packed 2378 r2378Den 2320 16 1 := by decide +kernel
private theorem r2378G146 : Budget r2378Packed 2378 r2378Den 2336 16 3 := by decide +kernel
private theorem r2378G147 : Budget r2378Packed 2378 r2378Den 2352 16 19 := by decide +kernel
private theorem r2378G148 : Budget r2378Packed 2378 r2378Den 2368 16 60 := by decide +kernel
private theorem r2378G149 : Budget r2378Packed 2378 r2378Den 2384 16 51 := by decide +kernel
private theorem r2378G150 : Budget r2378Packed 2378 r2378Den 2400 16 37 := by decide +kernel
private theorem r2378G151 : Budget r2378Packed 2378 r2378Den 2416 16 25 := by decide +kernel
private theorem r2378G152 : Budget r2378Packed 2378 r2378Den 2432 16 20 := by decide +kernel
private theorem r2378G153 : Budget r2378Packed 2378 r2378Den 2448 16 13 := by decide +kernel
private theorem r2378G154 : Budget r2378Packed 2378 r2378Den 2464 16 18 := by decide +kernel
private theorem r2378G155 : Budget r2378Packed 2378 r2378Den 2480 16 10 := by decide +kernel
private theorem r2378G156 : Budget r2378Packed 2378 r2378Den 2496 16 19 := by decide +kernel
private theorem r2378G157 : Budget r2378Packed 2378 r2378Den 2512 16 17 := by decide +kernel
private theorem r2378G158 : Budget r2378Packed 2378 r2378Den 2528 16 20 := by decide +kernel
private theorem r2378G159 : Budget r2378Packed 2378 r2378Den 2544 16 37 := by decide +kernel
private theorem r2378G160 : Budget r2378Packed 2378 r2378Den 2560 16 56 := by decide +kernel
private theorem r2378G161 : Budget r2378Packed 2378 r2378Den 2576 16 46 := by decide +kernel
private theorem r2378G162 : Budget r2378Packed 2378 r2378Den 2592 16 68 := by decide +kernel
private theorem r2378G163 : Budget r2378Packed 2378 r2378Den 2608 16 59 := by decide +kernel
private theorem r2378G164 : Budget r2378Packed 2378 r2378Den 2624 16 100 := by decide +kernel
private theorem r2378G165 : Budget r2378Packed 2378 r2378Den 2640 16 99 := by decide +kernel
private theorem r2378G166 : Budget r2378Packed 2378 r2378Den 2656 16 189 := by decide +kernel
private theorem r2378G167 : Budget r2378Packed 2378 r2378Den 2672 16 125 := by decide +kernel
private theorem r2378G168 : Budget r2378Packed 2378 r2378Den 2688 16 5 := by decide +kernel
private theorem r2378G169 : Budget r2378Packed 2378 r2378Den 2704 4 0 := by decide +kernel
private theorem r2378S2304N32 : Budget r2378Packed 2378 r2378Den 2304 32 2 := @join r2378Packed 2378 r2378Den 2304 16 16 1 1 r2378G144 r2378G145
private theorem r2378S2336N32 : Budget r2378Packed 2378 r2378Den 2336 32 22 := @join r2378Packed 2378 r2378Den 2336 16 16 3 19 r2378G146 r2378G147
private theorem r2378S2368N32 : Budget r2378Packed 2378 r2378Den 2368 32 111 := @join r2378Packed 2378 r2378Den 2368 16 16 60 51 r2378G148 r2378G149
private theorem r2378S2400N32 : Budget r2378Packed 2378 r2378Den 2400 32 62 := @join r2378Packed 2378 r2378Den 2400 16 16 37 25 r2378G150 r2378G151
private theorem r2378S2432N32 : Budget r2378Packed 2378 r2378Den 2432 32 33 := @join r2378Packed 2378 r2378Den 2432 16 16 20 13 r2378G152 r2378G153
private theorem r2378S2464N32 : Budget r2378Packed 2378 r2378Den 2464 32 28 := @join r2378Packed 2378 r2378Den 2464 16 16 18 10 r2378G154 r2378G155
private theorem r2378S2496N32 : Budget r2378Packed 2378 r2378Den 2496 32 36 := @join r2378Packed 2378 r2378Den 2496 16 16 19 17 r2378G156 r2378G157
private theorem r2378S2528N32 : Budget r2378Packed 2378 r2378Den 2528 32 57 := @join r2378Packed 2378 r2378Den 2528 16 16 20 37 r2378G158 r2378G159
private theorem r2378S2560N32 : Budget r2378Packed 2378 r2378Den 2560 32 102 := @join r2378Packed 2378 r2378Den 2560 16 16 56 46 r2378G160 r2378G161
private theorem r2378S2592N32 : Budget r2378Packed 2378 r2378Den 2592 32 127 := @join r2378Packed 2378 r2378Den 2592 16 16 68 59 r2378G162 r2378G163
private theorem r2378S2624N32 : Budget r2378Packed 2378 r2378Den 2624 32 199 := @join r2378Packed 2378 r2378Den 2624 16 16 100 99 r2378G164 r2378G165
private theorem r2378S2656N32 : Budget r2378Packed 2378 r2378Den 2656 32 314 := @join r2378Packed 2378 r2378Den 2656 16 16 189 125 r2378G166 r2378G167
private theorem r2378S2688N20 : Budget r2378Packed 2378 r2378Den 2688 20 5 := @join r2378Packed 2378 r2378Den 2688 16 4 5 0 r2378G168 r2378G169
private theorem r2378S2304N64 : Budget r2378Packed 2378 r2378Den 2304 64 24 := @join r2378Packed 2378 r2378Den 2304 32 32 2 22 r2378S2304N32 r2378S2336N32
private theorem r2378S2368N64 : Budget r2378Packed 2378 r2378Den 2368 64 173 := @join r2378Packed 2378 r2378Den 2368 32 32 111 62 r2378S2368N32 r2378S2400N32
private theorem r2378S2432N64 : Budget r2378Packed 2378 r2378Den 2432 64 61 := @join r2378Packed 2378 r2378Den 2432 32 32 33 28 r2378S2432N32 r2378S2464N32
private theorem r2378S2496N64 : Budget r2378Packed 2378 r2378Den 2496 64 93 := @join r2378Packed 2378 r2378Den 2496 32 32 36 57 r2378S2496N32 r2378S2528N32
private theorem r2378S2560N64 : Budget r2378Packed 2378 r2378Den 2560 64 229 := @join r2378Packed 2378 r2378Den 2560 32 32 102 127 r2378S2560N32 r2378S2592N32
private theorem r2378S2624N64 : Budget r2378Packed 2378 r2378Den 2624 64 513 := @join r2378Packed 2378 r2378Den 2624 32 32 199 314 r2378S2624N32 r2378S2656N32
private theorem r2378S2304N128 : Budget r2378Packed 2378 r2378Den 2304 128 197 := @join r2378Packed 2378 r2378Den 2304 64 64 24 173 r2378S2304N64 r2378S2368N64
private theorem r2378S2432N128 : Budget r2378Packed 2378 r2378Den 2432 128 154 := @join r2378Packed 2378 r2378Den 2432 64 64 61 93 r2378S2432N64 r2378S2496N64
private theorem r2378S2560N128 : Budget r2378Packed 2378 r2378Den 2560 128 742 := @join r2378Packed 2378 r2378Den 2560 64 64 229 513 r2378S2560N64 r2378S2624N64
private theorem r2378S2304N256 : Budget r2378Packed 2378 r2378Den 2304 256 351 := @join r2378Packed 2378 r2378Den 2304 128 128 197 154 r2378S2304N128 r2378S2432N128
private theorem r2378S2560N148 : Budget r2378Packed 2378 r2378Den 2560 148 747 := @join r2378Packed 2378 r2378Den 2560 128 20 742 5 r2378S2560N128 r2378S2688N20
private theorem r2378S2304N404 : Budget r2378Packed 2378 r2378Den 2304 404 1098 := @join r2378Packed 2378 r2378Den 2304 256 148 351 747 r2378S2304N256 r2378S2560N148
theorem r2378Part3 : Budget r2378Packed 2378 r2378Den 2304 404 1098 := r2378S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
