import Round2uBatch2278Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2278G144 : Budget r2278Packed 2278 r2278Den 2304 16 26 := by decide +kernel
private theorem r2278G145 : Budget r2278Packed 2278 r2278Den 2320 16 16 := by decide +kernel
private theorem r2278G146 : Budget r2278Packed 2278 r2278Den 2336 16 6 := by decide +kernel
private theorem r2278G147 : Budget r2278Packed 2278 r2278Den 2352 16 6 := by decide +kernel
private theorem r2278G148 : Budget r2278Packed 2278 r2278Den 2368 16 4 := by decide +kernel
private theorem r2278G149 : Budget r2278Packed 2278 r2278Den 2384 16 4 := by decide +kernel
private theorem r2278G150 : Budget r2278Packed 2278 r2278Den 2400 16 3 := by decide +kernel
private theorem r2278G151 : Budget r2278Packed 2278 r2278Den 2416 16 2 := by decide +kernel
private theorem r2278G152 : Budget r2278Packed 2278 r2278Den 2432 16 2 := by decide +kernel
private theorem r2278G153 : Budget r2278Packed 2278 r2278Den 2448 16 2 := by decide +kernel
private theorem r2278G154 : Budget r2278Packed 2278 r2278Den 2464 16 2 := by decide +kernel
private theorem r2278G155 : Budget r2278Packed 2278 r2278Den 2480 16 1 := by decide +kernel
private theorem r2278G156 : Budget r2278Packed 2278 r2278Den 2496 16 2 := by decide +kernel
private theorem r2278G157 : Budget r2278Packed 2278 r2278Den 2512 16 2 := by decide +kernel
private theorem r2278G158 : Budget r2278Packed 2278 r2278Den 2528 16 3 := by decide +kernel
private theorem r2278G159 : Budget r2278Packed 2278 r2278Den 2544 16 3 := by decide +kernel
private theorem r2278G160 : Budget r2278Packed 2278 r2278Den 2560 16 4 := by decide +kernel
private theorem r2278G161 : Budget r2278Packed 2278 r2278Den 2576 16 8 := by decide +kernel
private theorem r2278G162 : Budget r2278Packed 2278 r2278Den 2592 16 5 := by decide +kernel
private theorem r2278G163 : Budget r2278Packed 2278 r2278Den 2608 16 8 := by decide +kernel
private theorem r2278G164 : Budget r2278Packed 2278 r2278Den 2624 16 8 := by decide +kernel
private theorem r2278G165 : Budget r2278Packed 2278 r2278Den 2640 16 5 := by decide +kernel
private theorem r2278G166 : Budget r2278Packed 2278 r2278Den 2656 16 12 := by decide +kernel
private theorem r2278G167 : Budget r2278Packed 2278 r2278Den 2672 16 6 := by decide +kernel
private theorem r2278G168 : Budget r2278Packed 2278 r2278Den 2688 16 1 := by decide +kernel
private theorem r2278G169 : Budget r2278Packed 2278 r2278Den 2704 4 0 := by decide +kernel
private theorem r2278S2304N32 : Budget r2278Packed 2278 r2278Den 2304 32 42 := @join r2278Packed 2278 r2278Den 2304 16 16 26 16 r2278G144 r2278G145
private theorem r2278S2336N32 : Budget r2278Packed 2278 r2278Den 2336 32 12 := @join r2278Packed 2278 r2278Den 2336 16 16 6 6 r2278G146 r2278G147
private theorem r2278S2368N32 : Budget r2278Packed 2278 r2278Den 2368 32 8 := @join r2278Packed 2278 r2278Den 2368 16 16 4 4 r2278G148 r2278G149
private theorem r2278S2400N32 : Budget r2278Packed 2278 r2278Den 2400 32 5 := @join r2278Packed 2278 r2278Den 2400 16 16 3 2 r2278G150 r2278G151
private theorem r2278S2432N32 : Budget r2278Packed 2278 r2278Den 2432 32 4 := @join r2278Packed 2278 r2278Den 2432 16 16 2 2 r2278G152 r2278G153
private theorem r2278S2464N32 : Budget r2278Packed 2278 r2278Den 2464 32 3 := @join r2278Packed 2278 r2278Den 2464 16 16 2 1 r2278G154 r2278G155
private theorem r2278S2496N32 : Budget r2278Packed 2278 r2278Den 2496 32 4 := @join r2278Packed 2278 r2278Den 2496 16 16 2 2 r2278G156 r2278G157
private theorem r2278S2528N32 : Budget r2278Packed 2278 r2278Den 2528 32 6 := @join r2278Packed 2278 r2278Den 2528 16 16 3 3 r2278G158 r2278G159
private theorem r2278S2560N32 : Budget r2278Packed 2278 r2278Den 2560 32 12 := @join r2278Packed 2278 r2278Den 2560 16 16 4 8 r2278G160 r2278G161
private theorem r2278S2592N32 : Budget r2278Packed 2278 r2278Den 2592 32 13 := @join r2278Packed 2278 r2278Den 2592 16 16 5 8 r2278G162 r2278G163
private theorem r2278S2624N32 : Budget r2278Packed 2278 r2278Den 2624 32 13 := @join r2278Packed 2278 r2278Den 2624 16 16 8 5 r2278G164 r2278G165
private theorem r2278S2656N32 : Budget r2278Packed 2278 r2278Den 2656 32 18 := @join r2278Packed 2278 r2278Den 2656 16 16 12 6 r2278G166 r2278G167
private theorem r2278S2688N20 : Budget r2278Packed 2278 r2278Den 2688 20 1 := @join r2278Packed 2278 r2278Den 2688 16 4 1 0 r2278G168 r2278G169
private theorem r2278S2304N64 : Budget r2278Packed 2278 r2278Den 2304 64 54 := @join r2278Packed 2278 r2278Den 2304 32 32 42 12 r2278S2304N32 r2278S2336N32
private theorem r2278S2368N64 : Budget r2278Packed 2278 r2278Den 2368 64 13 := @join r2278Packed 2278 r2278Den 2368 32 32 8 5 r2278S2368N32 r2278S2400N32
private theorem r2278S2432N64 : Budget r2278Packed 2278 r2278Den 2432 64 7 := @join r2278Packed 2278 r2278Den 2432 32 32 4 3 r2278S2432N32 r2278S2464N32
private theorem r2278S2496N64 : Budget r2278Packed 2278 r2278Den 2496 64 10 := @join r2278Packed 2278 r2278Den 2496 32 32 4 6 r2278S2496N32 r2278S2528N32
private theorem r2278S2560N64 : Budget r2278Packed 2278 r2278Den 2560 64 25 := @join r2278Packed 2278 r2278Den 2560 32 32 12 13 r2278S2560N32 r2278S2592N32
private theorem r2278S2624N64 : Budget r2278Packed 2278 r2278Den 2624 64 31 := @join r2278Packed 2278 r2278Den 2624 32 32 13 18 r2278S2624N32 r2278S2656N32
private theorem r2278S2304N128 : Budget r2278Packed 2278 r2278Den 2304 128 67 := @join r2278Packed 2278 r2278Den 2304 64 64 54 13 r2278S2304N64 r2278S2368N64
private theorem r2278S2432N128 : Budget r2278Packed 2278 r2278Den 2432 128 17 := @join r2278Packed 2278 r2278Den 2432 64 64 7 10 r2278S2432N64 r2278S2496N64
private theorem r2278S2560N128 : Budget r2278Packed 2278 r2278Den 2560 128 56 := @join r2278Packed 2278 r2278Den 2560 64 64 25 31 r2278S2560N64 r2278S2624N64
private theorem r2278S2304N256 : Budget r2278Packed 2278 r2278Den 2304 256 84 := @join r2278Packed 2278 r2278Den 2304 128 128 67 17 r2278S2304N128 r2278S2432N128
private theorem r2278S2560N148 : Budget r2278Packed 2278 r2278Den 2560 148 57 := @join r2278Packed 2278 r2278Den 2560 128 20 56 1 r2278S2560N128 r2278S2688N20
private theorem r2278S2304N404 : Budget r2278Packed 2278 r2278Den 2304 404 141 := @join r2278Packed 2278 r2278Den 2304 256 148 84 57 r2278S2304N256 r2278S2560N148
theorem r2278Part3 : Budget r2278Packed 2278 r2278Den 2304 404 141 := r2278S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
