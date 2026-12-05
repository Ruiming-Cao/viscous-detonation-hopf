import Round2uBatch2683Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2683G144 : Budget r2683Packed 2683 r2683Den 2304 16 1 := by decide +kernel
private theorem r2683G145 : Budget r2683Packed 2683 r2683Den 2320 16 1 := by decide +kernel
private theorem r2683G146 : Budget r2683Packed 2683 r2683Den 2336 16 1 := by decide +kernel
private theorem r2683G147 : Budget r2683Packed 2683 r2683Den 2352 16 1 := by decide +kernel
private theorem r2683G148 : Budget r2683Packed 2683 r2683Den 2368 16 1 := by decide +kernel
private theorem r2683G149 : Budget r2683Packed 2683 r2683Den 2384 16 17 := by decide +kernel
private theorem r2683G150 : Budget r2683Packed 2683 r2683Den 2400 16 15 := by decide +kernel
private theorem r2683G151 : Budget r2683Packed 2683 r2683Den 2416 16 13 := by decide +kernel
private theorem r2683G152 : Budget r2683Packed 2683 r2683Den 2432 16 12 := by decide +kernel
private theorem r2683G153 : Budget r2683Packed 2683 r2683Den 2448 16 8 := by decide +kernel
private theorem r2683G154 : Budget r2683Packed 2683 r2683Den 2464 16 6 := by decide +kernel
private theorem r2683G155 : Budget r2683Packed 2683 r2683Den 2480 16 9 := by decide +kernel
private theorem r2683G156 : Budget r2683Packed 2683 r2683Den 2496 16 17 := by decide +kernel
private theorem r2683G157 : Budget r2683Packed 2683 r2683Den 2512 16 15 := by decide +kernel
private theorem r2683G158 : Budget r2683Packed 2683 r2683Den 2528 16 11 := by decide +kernel
private theorem r2683G159 : Budget r2683Packed 2683 r2683Den 2544 16 16 := by decide +kernel
private theorem r2683G160 : Budget r2683Packed 2683 r2683Den 2560 16 17 := by decide +kernel
private theorem r2683G161 : Budget r2683Packed 2683 r2683Den 2576 16 42 := by decide +kernel
private theorem r2683G162 : Budget r2683Packed 2683 r2683Den 2592 16 57 := by decide +kernel
private theorem r2683G163 : Budget r2683Packed 2683 r2683Den 2608 16 113 := by decide +kernel
private theorem r2683G164 : Budget r2683Packed 2683 r2683Den 2624 16 120 := by decide +kernel
private theorem r2683G165 : Budget r2683Packed 2683 r2683Den 2640 16 112 := by decide +kernel
private theorem r2683G166 : Budget r2683Packed 2683 r2683Den 2656 16 298 := by decide +kernel
private theorem r2683G167 : Budget r2683Packed 2683 r2683Den 2672 16 407 := by decide +kernel
private theorem r2683G168 : Budget r2683Packed 2683 r2683Den 2688 16 3 := by decide +kernel
private theorem r2683G169 : Budget r2683Packed 2683 r2683Den 2704 4 0 := by decide +kernel
private theorem r2683S2304N32 : Budget r2683Packed 2683 r2683Den 2304 32 2 := @join r2683Packed 2683 r2683Den 2304 16 16 1 1 r2683G144 r2683G145
private theorem r2683S2336N32 : Budget r2683Packed 2683 r2683Den 2336 32 2 := @join r2683Packed 2683 r2683Den 2336 16 16 1 1 r2683G146 r2683G147
private theorem r2683S2368N32 : Budget r2683Packed 2683 r2683Den 2368 32 18 := @join r2683Packed 2683 r2683Den 2368 16 16 1 17 r2683G148 r2683G149
private theorem r2683S2400N32 : Budget r2683Packed 2683 r2683Den 2400 32 28 := @join r2683Packed 2683 r2683Den 2400 16 16 15 13 r2683G150 r2683G151
private theorem r2683S2432N32 : Budget r2683Packed 2683 r2683Den 2432 32 20 := @join r2683Packed 2683 r2683Den 2432 16 16 12 8 r2683G152 r2683G153
private theorem r2683S2464N32 : Budget r2683Packed 2683 r2683Den 2464 32 15 := @join r2683Packed 2683 r2683Den 2464 16 16 6 9 r2683G154 r2683G155
private theorem r2683S2496N32 : Budget r2683Packed 2683 r2683Den 2496 32 32 := @join r2683Packed 2683 r2683Den 2496 16 16 17 15 r2683G156 r2683G157
private theorem r2683S2528N32 : Budget r2683Packed 2683 r2683Den 2528 32 27 := @join r2683Packed 2683 r2683Den 2528 16 16 11 16 r2683G158 r2683G159
private theorem r2683S2560N32 : Budget r2683Packed 2683 r2683Den 2560 32 59 := @join r2683Packed 2683 r2683Den 2560 16 16 17 42 r2683G160 r2683G161
private theorem r2683S2592N32 : Budget r2683Packed 2683 r2683Den 2592 32 170 := @join r2683Packed 2683 r2683Den 2592 16 16 57 113 r2683G162 r2683G163
private theorem r2683S2624N32 : Budget r2683Packed 2683 r2683Den 2624 32 232 := @join r2683Packed 2683 r2683Den 2624 16 16 120 112 r2683G164 r2683G165
private theorem r2683S2656N32 : Budget r2683Packed 2683 r2683Den 2656 32 705 := @join r2683Packed 2683 r2683Den 2656 16 16 298 407 r2683G166 r2683G167
private theorem r2683S2688N20 : Budget r2683Packed 2683 r2683Den 2688 20 3 := @join r2683Packed 2683 r2683Den 2688 16 4 3 0 r2683G168 r2683G169
private theorem r2683S2304N64 : Budget r2683Packed 2683 r2683Den 2304 64 4 := @join r2683Packed 2683 r2683Den 2304 32 32 2 2 r2683S2304N32 r2683S2336N32
private theorem r2683S2368N64 : Budget r2683Packed 2683 r2683Den 2368 64 46 := @join r2683Packed 2683 r2683Den 2368 32 32 18 28 r2683S2368N32 r2683S2400N32
private theorem r2683S2432N64 : Budget r2683Packed 2683 r2683Den 2432 64 35 := @join r2683Packed 2683 r2683Den 2432 32 32 20 15 r2683S2432N32 r2683S2464N32
private theorem r2683S2496N64 : Budget r2683Packed 2683 r2683Den 2496 64 59 := @join r2683Packed 2683 r2683Den 2496 32 32 32 27 r2683S2496N32 r2683S2528N32
private theorem r2683S2560N64 : Budget r2683Packed 2683 r2683Den 2560 64 229 := @join r2683Packed 2683 r2683Den 2560 32 32 59 170 r2683S2560N32 r2683S2592N32
private theorem r2683S2624N64 : Budget r2683Packed 2683 r2683Den 2624 64 937 := @join r2683Packed 2683 r2683Den 2624 32 32 232 705 r2683S2624N32 r2683S2656N32
private theorem r2683S2304N128 : Budget r2683Packed 2683 r2683Den 2304 128 50 := @join r2683Packed 2683 r2683Den 2304 64 64 4 46 r2683S2304N64 r2683S2368N64
private theorem r2683S2432N128 : Budget r2683Packed 2683 r2683Den 2432 128 94 := @join r2683Packed 2683 r2683Den 2432 64 64 35 59 r2683S2432N64 r2683S2496N64
private theorem r2683S2560N128 : Budget r2683Packed 2683 r2683Den 2560 128 1166 := @join r2683Packed 2683 r2683Den 2560 64 64 229 937 r2683S2560N64 r2683S2624N64
private theorem r2683S2304N256 : Budget r2683Packed 2683 r2683Den 2304 256 144 := @join r2683Packed 2683 r2683Den 2304 128 128 50 94 r2683S2304N128 r2683S2432N128
private theorem r2683S2560N148 : Budget r2683Packed 2683 r2683Den 2560 148 1169 := @join r2683Packed 2683 r2683Den 2560 128 20 1166 3 r2683S2560N128 r2683S2688N20
private theorem r2683S2304N404 : Budget r2683Packed 2683 r2683Den 2304 404 1313 := @join r2683Packed 2683 r2683Den 2304 256 148 144 1169 r2683S2304N256 r2683S2560N148
theorem r2683Part3 : Budget r2683Packed 2683 r2683Den 2304 404 1313 := r2683S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
