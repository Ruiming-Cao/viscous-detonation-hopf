import Round2uBatch2459Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2459G144 : Budget r2459Packed 2459 r2459Den 2304 16 1 := by decide +kernel
private theorem r2459G145 : Budget r2459Packed 2459 r2459Den 2320 16 1 := by decide +kernel
private theorem r2459G146 : Budget r2459Packed 2459 r2459Den 2336 16 1 := by decide +kernel
private theorem r2459G147 : Budget r2459Packed 2459 r2459Den 2352 16 1 := by decide +kernel
private theorem r2459G148 : Budget r2459Packed 2459 r2459Den 2368 16 2 := by decide +kernel
private theorem r2459G149 : Budget r2459Packed 2459 r2459Den 2384 16 64 := by decide +kernel
private theorem r2459G150 : Budget r2459Packed 2459 r2459Den 2400 16 33 := by decide +kernel
private theorem r2459G151 : Budget r2459Packed 2459 r2459Den 2416 16 46 := by decide +kernel
private theorem r2459G152 : Budget r2459Packed 2459 r2459Den 2432 16 48 := by decide +kernel
private theorem r2459G153 : Budget r2459Packed 2459 r2459Den 2448 16 54 := by decide +kernel
private theorem r2459G154 : Budget r2459Packed 2459 r2459Den 2464 16 28 := by decide +kernel
private theorem r2459G155 : Budget r2459Packed 2459 r2459Den 2480 16 26 := by decide +kernel
private theorem r2459G156 : Budget r2459Packed 2459 r2459Den 2496 16 16 := by decide +kernel
private theorem r2459G157 : Budget r2459Packed 2459 r2459Den 2512 16 26 := by decide +kernel
private theorem r2459G158 : Budget r2459Packed 2459 r2459Den 2528 16 24 := by decide +kernel
private theorem r2459G159 : Budget r2459Packed 2459 r2459Den 2544 16 31 := by decide +kernel
private theorem r2459G160 : Budget r2459Packed 2459 r2459Den 2560 16 60 := by decide +kernel
private theorem r2459G161 : Budget r2459Packed 2459 r2459Den 2576 16 85 := by decide +kernel
private theorem r2459G162 : Budget r2459Packed 2459 r2459Den 2592 16 63 := by decide +kernel
private theorem r2459G163 : Budget r2459Packed 2459 r2459Den 2608 16 142 := by decide +kernel
private theorem r2459G164 : Budget r2459Packed 2459 r2459Den 2624 16 104 := by decide +kernel
private theorem r2459G165 : Budget r2459Packed 2459 r2459Den 2640 16 280 := by decide +kernel
private theorem r2459G166 : Budget r2459Packed 2459 r2459Den 2656 16 180 := by decide +kernel
private theorem r2459G167 : Budget r2459Packed 2459 r2459Den 2672 16 176 := by decide +kernel
private theorem r2459G168 : Budget r2459Packed 2459 r2459Den 2688 16 6 := by decide +kernel
private theorem r2459G169 : Budget r2459Packed 2459 r2459Den 2704 4 0 := by decide +kernel
private theorem r2459S2304N32 : Budget r2459Packed 2459 r2459Den 2304 32 2 := @join r2459Packed 2459 r2459Den 2304 16 16 1 1 r2459G144 r2459G145
private theorem r2459S2336N32 : Budget r2459Packed 2459 r2459Den 2336 32 2 := @join r2459Packed 2459 r2459Den 2336 16 16 1 1 r2459G146 r2459G147
private theorem r2459S2368N32 : Budget r2459Packed 2459 r2459Den 2368 32 66 := @join r2459Packed 2459 r2459Den 2368 16 16 2 64 r2459G148 r2459G149
private theorem r2459S2400N32 : Budget r2459Packed 2459 r2459Den 2400 32 79 := @join r2459Packed 2459 r2459Den 2400 16 16 33 46 r2459G150 r2459G151
private theorem r2459S2432N32 : Budget r2459Packed 2459 r2459Den 2432 32 102 := @join r2459Packed 2459 r2459Den 2432 16 16 48 54 r2459G152 r2459G153
private theorem r2459S2464N32 : Budget r2459Packed 2459 r2459Den 2464 32 54 := @join r2459Packed 2459 r2459Den 2464 16 16 28 26 r2459G154 r2459G155
private theorem r2459S2496N32 : Budget r2459Packed 2459 r2459Den 2496 32 42 := @join r2459Packed 2459 r2459Den 2496 16 16 16 26 r2459G156 r2459G157
private theorem r2459S2528N32 : Budget r2459Packed 2459 r2459Den 2528 32 55 := @join r2459Packed 2459 r2459Den 2528 16 16 24 31 r2459G158 r2459G159
private theorem r2459S2560N32 : Budget r2459Packed 2459 r2459Den 2560 32 145 := @join r2459Packed 2459 r2459Den 2560 16 16 60 85 r2459G160 r2459G161
private theorem r2459S2592N32 : Budget r2459Packed 2459 r2459Den 2592 32 205 := @join r2459Packed 2459 r2459Den 2592 16 16 63 142 r2459G162 r2459G163
private theorem r2459S2624N32 : Budget r2459Packed 2459 r2459Den 2624 32 384 := @join r2459Packed 2459 r2459Den 2624 16 16 104 280 r2459G164 r2459G165
private theorem r2459S2656N32 : Budget r2459Packed 2459 r2459Den 2656 32 356 := @join r2459Packed 2459 r2459Den 2656 16 16 180 176 r2459G166 r2459G167
private theorem r2459S2688N20 : Budget r2459Packed 2459 r2459Den 2688 20 6 := @join r2459Packed 2459 r2459Den 2688 16 4 6 0 r2459G168 r2459G169
private theorem r2459S2304N64 : Budget r2459Packed 2459 r2459Den 2304 64 4 := @join r2459Packed 2459 r2459Den 2304 32 32 2 2 r2459S2304N32 r2459S2336N32
private theorem r2459S2368N64 : Budget r2459Packed 2459 r2459Den 2368 64 145 := @join r2459Packed 2459 r2459Den 2368 32 32 66 79 r2459S2368N32 r2459S2400N32
private theorem r2459S2432N64 : Budget r2459Packed 2459 r2459Den 2432 64 156 := @join r2459Packed 2459 r2459Den 2432 32 32 102 54 r2459S2432N32 r2459S2464N32
private theorem r2459S2496N64 : Budget r2459Packed 2459 r2459Den 2496 64 97 := @join r2459Packed 2459 r2459Den 2496 32 32 42 55 r2459S2496N32 r2459S2528N32
private theorem r2459S2560N64 : Budget r2459Packed 2459 r2459Den 2560 64 350 := @join r2459Packed 2459 r2459Den 2560 32 32 145 205 r2459S2560N32 r2459S2592N32
private theorem r2459S2624N64 : Budget r2459Packed 2459 r2459Den 2624 64 740 := @join r2459Packed 2459 r2459Den 2624 32 32 384 356 r2459S2624N32 r2459S2656N32
private theorem r2459S2304N128 : Budget r2459Packed 2459 r2459Den 2304 128 149 := @join r2459Packed 2459 r2459Den 2304 64 64 4 145 r2459S2304N64 r2459S2368N64
private theorem r2459S2432N128 : Budget r2459Packed 2459 r2459Den 2432 128 253 := @join r2459Packed 2459 r2459Den 2432 64 64 156 97 r2459S2432N64 r2459S2496N64
private theorem r2459S2560N128 : Budget r2459Packed 2459 r2459Den 2560 128 1090 := @join r2459Packed 2459 r2459Den 2560 64 64 350 740 r2459S2560N64 r2459S2624N64
private theorem r2459S2304N256 : Budget r2459Packed 2459 r2459Den 2304 256 402 := @join r2459Packed 2459 r2459Den 2304 128 128 149 253 r2459S2304N128 r2459S2432N128
private theorem r2459S2560N148 : Budget r2459Packed 2459 r2459Den 2560 148 1096 := @join r2459Packed 2459 r2459Den 2560 128 20 1090 6 r2459S2560N128 r2459S2688N20
private theorem r2459S2304N404 : Budget r2459Packed 2459 r2459Den 2304 404 1498 := @join r2459Packed 2459 r2459Den 2304 256 148 402 1096 r2459S2304N256 r2459S2560N148
theorem r2459Part3 : Budget r2459Packed 2459 r2459Den 2304 404 1498 := r2459S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
