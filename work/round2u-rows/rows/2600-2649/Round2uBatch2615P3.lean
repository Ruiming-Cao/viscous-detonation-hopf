import Round2uBatch2615Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2615G144 : Budget r2615Packed 2615 r2615Den 2304 16 1 := by decide +kernel
private theorem r2615G145 : Budget r2615Packed 2615 r2615Den 2320 16 1 := by decide +kernel
private theorem r2615G146 : Budget r2615Packed 2615 r2615Den 2336 16 1 := by decide +kernel
private theorem r2615G147 : Budget r2615Packed 2615 r2615Den 2352 16 1 := by decide +kernel
private theorem r2615G148 : Budget r2615Packed 2615 r2615Den 2368 16 1 := by decide +kernel
private theorem r2615G149 : Budget r2615Packed 2615 r2615Den 2384 16 10 := by decide +kernel
private theorem r2615G150 : Budget r2615Packed 2615 r2615Den 2400 16 13 := by decide +kernel
private theorem r2615G151 : Budget r2615Packed 2615 r2615Den 2416 16 12 := by decide +kernel
private theorem r2615G152 : Budget r2615Packed 2615 r2615Den 2432 16 12 := by decide +kernel
private theorem r2615G153 : Budget r2615Packed 2615 r2615Den 2448 16 7 := by decide +kernel
private theorem r2615G154 : Budget r2615Packed 2615 r2615Den 2464 16 5 := by decide +kernel
private theorem r2615G155 : Budget r2615Packed 2615 r2615Den 2480 16 5 := by decide +kernel
private theorem r2615G156 : Budget r2615Packed 2615 r2615Den 2496 16 8 := by decide +kernel
private theorem r2615G157 : Budget r2615Packed 2615 r2615Den 2512 16 6 := by decide +kernel
private theorem r2615G158 : Budget r2615Packed 2615 r2615Den 2528 16 21 := by decide +kernel
private theorem r2615G159 : Budget r2615Packed 2615 r2615Den 2544 16 38 := by decide +kernel
private theorem r2615G160 : Budget r2615Packed 2615 r2615Den 2560 16 85 := by decide +kernel
private theorem r2615G161 : Budget r2615Packed 2615 r2615Den 2576 16 54 := by decide +kernel
private theorem r2615G162 : Budget r2615Packed 2615 r2615Den 2592 16 226 := by decide +kernel
private theorem r2615G163 : Budget r2615Packed 2615 r2615Den 2608 16 60 := by decide +kernel
private theorem r2615G164 : Budget r2615Packed 2615 r2615Den 2624 16 28 := by decide +kernel
private theorem r2615G165 : Budget r2615Packed 2615 r2615Den 2640 16 55 := by decide +kernel
private theorem r2615G166 : Budget r2615Packed 2615 r2615Den 2656 16 80 := by decide +kernel
private theorem r2615G167 : Budget r2615Packed 2615 r2615Den 2672 16 36 := by decide +kernel
private theorem r2615G168 : Budget r2615Packed 2615 r2615Den 2688 16 2 := by decide +kernel
private theorem r2615G169 : Budget r2615Packed 2615 r2615Den 2704 4 0 := by decide +kernel
private theorem r2615S2304N32 : Budget r2615Packed 2615 r2615Den 2304 32 2 := @join r2615Packed 2615 r2615Den 2304 16 16 1 1 r2615G144 r2615G145
private theorem r2615S2336N32 : Budget r2615Packed 2615 r2615Den 2336 32 2 := @join r2615Packed 2615 r2615Den 2336 16 16 1 1 r2615G146 r2615G147
private theorem r2615S2368N32 : Budget r2615Packed 2615 r2615Den 2368 32 11 := @join r2615Packed 2615 r2615Den 2368 16 16 1 10 r2615G148 r2615G149
private theorem r2615S2400N32 : Budget r2615Packed 2615 r2615Den 2400 32 25 := @join r2615Packed 2615 r2615Den 2400 16 16 13 12 r2615G150 r2615G151
private theorem r2615S2432N32 : Budget r2615Packed 2615 r2615Den 2432 32 19 := @join r2615Packed 2615 r2615Den 2432 16 16 12 7 r2615G152 r2615G153
private theorem r2615S2464N32 : Budget r2615Packed 2615 r2615Den 2464 32 10 := @join r2615Packed 2615 r2615Den 2464 16 16 5 5 r2615G154 r2615G155
private theorem r2615S2496N32 : Budget r2615Packed 2615 r2615Den 2496 32 14 := @join r2615Packed 2615 r2615Den 2496 16 16 8 6 r2615G156 r2615G157
private theorem r2615S2528N32 : Budget r2615Packed 2615 r2615Den 2528 32 59 := @join r2615Packed 2615 r2615Den 2528 16 16 21 38 r2615G158 r2615G159
private theorem r2615S2560N32 : Budget r2615Packed 2615 r2615Den 2560 32 139 := @join r2615Packed 2615 r2615Den 2560 16 16 85 54 r2615G160 r2615G161
private theorem r2615S2592N32 : Budget r2615Packed 2615 r2615Den 2592 32 286 := @join r2615Packed 2615 r2615Den 2592 16 16 226 60 r2615G162 r2615G163
private theorem r2615S2624N32 : Budget r2615Packed 2615 r2615Den 2624 32 83 := @join r2615Packed 2615 r2615Den 2624 16 16 28 55 r2615G164 r2615G165
private theorem r2615S2656N32 : Budget r2615Packed 2615 r2615Den 2656 32 116 := @join r2615Packed 2615 r2615Den 2656 16 16 80 36 r2615G166 r2615G167
private theorem r2615S2688N20 : Budget r2615Packed 2615 r2615Den 2688 20 2 := @join r2615Packed 2615 r2615Den 2688 16 4 2 0 r2615G168 r2615G169
private theorem r2615S2304N64 : Budget r2615Packed 2615 r2615Den 2304 64 4 := @join r2615Packed 2615 r2615Den 2304 32 32 2 2 r2615S2304N32 r2615S2336N32
private theorem r2615S2368N64 : Budget r2615Packed 2615 r2615Den 2368 64 36 := @join r2615Packed 2615 r2615Den 2368 32 32 11 25 r2615S2368N32 r2615S2400N32
private theorem r2615S2432N64 : Budget r2615Packed 2615 r2615Den 2432 64 29 := @join r2615Packed 2615 r2615Den 2432 32 32 19 10 r2615S2432N32 r2615S2464N32
private theorem r2615S2496N64 : Budget r2615Packed 2615 r2615Den 2496 64 73 := @join r2615Packed 2615 r2615Den 2496 32 32 14 59 r2615S2496N32 r2615S2528N32
private theorem r2615S2560N64 : Budget r2615Packed 2615 r2615Den 2560 64 425 := @join r2615Packed 2615 r2615Den 2560 32 32 139 286 r2615S2560N32 r2615S2592N32
private theorem r2615S2624N64 : Budget r2615Packed 2615 r2615Den 2624 64 199 := @join r2615Packed 2615 r2615Den 2624 32 32 83 116 r2615S2624N32 r2615S2656N32
private theorem r2615S2304N128 : Budget r2615Packed 2615 r2615Den 2304 128 40 := @join r2615Packed 2615 r2615Den 2304 64 64 4 36 r2615S2304N64 r2615S2368N64
private theorem r2615S2432N128 : Budget r2615Packed 2615 r2615Den 2432 128 102 := @join r2615Packed 2615 r2615Den 2432 64 64 29 73 r2615S2432N64 r2615S2496N64
private theorem r2615S2560N128 : Budget r2615Packed 2615 r2615Den 2560 128 624 := @join r2615Packed 2615 r2615Den 2560 64 64 425 199 r2615S2560N64 r2615S2624N64
private theorem r2615S2304N256 : Budget r2615Packed 2615 r2615Den 2304 256 142 := @join r2615Packed 2615 r2615Den 2304 128 128 40 102 r2615S2304N128 r2615S2432N128
private theorem r2615S2560N148 : Budget r2615Packed 2615 r2615Den 2560 148 626 := @join r2615Packed 2615 r2615Den 2560 128 20 624 2 r2615S2560N128 r2615S2688N20
private theorem r2615S2304N404 : Budget r2615Packed 2615 r2615Den 2304 404 768 := @join r2615Packed 2615 r2615Den 2304 256 148 142 626 r2615S2304N256 r2615S2560N148
theorem r2615Part3 : Budget r2615Packed 2615 r2615Den 2304 404 768 := r2615S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
