import Round2uBatch2540Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2540G144 : Budget r2540Packed 2540 r2540Den 2304 16 1 := by decide +kernel
private theorem r2540G145 : Budget r2540Packed 2540 r2540Den 2320 16 1 := by decide +kernel
private theorem r2540G146 : Budget r2540Packed 2540 r2540Den 2336 16 1 := by decide +kernel
private theorem r2540G147 : Budget r2540Packed 2540 r2540Den 2352 16 1 := by decide +kernel
private theorem r2540G148 : Budget r2540Packed 2540 r2540Den 2368 16 1 := by decide +kernel
private theorem r2540G149 : Budget r2540Packed 2540 r2540Den 2384 16 49 := by decide +kernel
private theorem r2540G150 : Budget r2540Packed 2540 r2540Den 2400 16 26 := by decide +kernel
private theorem r2540G151 : Budget r2540Packed 2540 r2540Den 2416 16 24 := by decide +kernel
private theorem r2540G152 : Budget r2540Packed 2540 r2540Den 2432 16 16 := by decide +kernel
private theorem r2540G153 : Budget r2540Packed 2540 r2540Den 2448 16 20 := by decide +kernel
private theorem r2540G154 : Budget r2540Packed 2540 r2540Den 2464 16 16 := by decide +kernel
private theorem r2540G155 : Budget r2540Packed 2540 r2540Den 2480 16 11 := by decide +kernel
private theorem r2540G156 : Budget r2540Packed 2540 r2540Den 2496 16 22 := by decide +kernel
private theorem r2540G157 : Budget r2540Packed 2540 r2540Den 2512 16 23 := by decide +kernel
private theorem r2540G158 : Budget r2540Packed 2540 r2540Den 2528 16 18 := by decide +kernel
private theorem r2540G159 : Budget r2540Packed 2540 r2540Den 2544 16 40 := by decide +kernel
private theorem r2540G160 : Budget r2540Packed 2540 r2540Den 2560 16 46 := by decide +kernel
private theorem r2540G161 : Budget r2540Packed 2540 r2540Den 2576 16 41 := by decide +kernel
private theorem r2540G162 : Budget r2540Packed 2540 r2540Den 2592 16 35 := by decide +kernel
private theorem r2540G163 : Budget r2540Packed 2540 r2540Den 2608 16 74 := by decide +kernel
private theorem r2540G164 : Budget r2540Packed 2540 r2540Den 2624 16 101 := by decide +kernel
private theorem r2540G165 : Budget r2540Packed 2540 r2540Den 2640 16 102 := by decide +kernel
private theorem r2540G166 : Budget r2540Packed 2540 r2540Den 2656 16 87 := by decide +kernel
private theorem r2540G167 : Budget r2540Packed 2540 r2540Den 2672 16 164 := by decide +kernel
private theorem r2540G168 : Budget r2540Packed 2540 r2540Den 2688 16 4 := by decide +kernel
private theorem r2540G169 : Budget r2540Packed 2540 r2540Den 2704 4 0 := by decide +kernel
private theorem r2540S2304N32 : Budget r2540Packed 2540 r2540Den 2304 32 2 := @join r2540Packed 2540 r2540Den 2304 16 16 1 1 r2540G144 r2540G145
private theorem r2540S2336N32 : Budget r2540Packed 2540 r2540Den 2336 32 2 := @join r2540Packed 2540 r2540Den 2336 16 16 1 1 r2540G146 r2540G147
private theorem r2540S2368N32 : Budget r2540Packed 2540 r2540Den 2368 32 50 := @join r2540Packed 2540 r2540Den 2368 16 16 1 49 r2540G148 r2540G149
private theorem r2540S2400N32 : Budget r2540Packed 2540 r2540Den 2400 32 50 := @join r2540Packed 2540 r2540Den 2400 16 16 26 24 r2540G150 r2540G151
private theorem r2540S2432N32 : Budget r2540Packed 2540 r2540Den 2432 32 36 := @join r2540Packed 2540 r2540Den 2432 16 16 16 20 r2540G152 r2540G153
private theorem r2540S2464N32 : Budget r2540Packed 2540 r2540Den 2464 32 27 := @join r2540Packed 2540 r2540Den 2464 16 16 16 11 r2540G154 r2540G155
private theorem r2540S2496N32 : Budget r2540Packed 2540 r2540Den 2496 32 45 := @join r2540Packed 2540 r2540Den 2496 16 16 22 23 r2540G156 r2540G157
private theorem r2540S2528N32 : Budget r2540Packed 2540 r2540Den 2528 32 58 := @join r2540Packed 2540 r2540Den 2528 16 16 18 40 r2540G158 r2540G159
private theorem r2540S2560N32 : Budget r2540Packed 2540 r2540Den 2560 32 87 := @join r2540Packed 2540 r2540Den 2560 16 16 46 41 r2540G160 r2540G161
private theorem r2540S2592N32 : Budget r2540Packed 2540 r2540Den 2592 32 109 := @join r2540Packed 2540 r2540Den 2592 16 16 35 74 r2540G162 r2540G163
private theorem r2540S2624N32 : Budget r2540Packed 2540 r2540Den 2624 32 203 := @join r2540Packed 2540 r2540Den 2624 16 16 101 102 r2540G164 r2540G165
private theorem r2540S2656N32 : Budget r2540Packed 2540 r2540Den 2656 32 251 := @join r2540Packed 2540 r2540Den 2656 16 16 87 164 r2540G166 r2540G167
private theorem r2540S2688N20 : Budget r2540Packed 2540 r2540Den 2688 20 4 := @join r2540Packed 2540 r2540Den 2688 16 4 4 0 r2540G168 r2540G169
private theorem r2540S2304N64 : Budget r2540Packed 2540 r2540Den 2304 64 4 := @join r2540Packed 2540 r2540Den 2304 32 32 2 2 r2540S2304N32 r2540S2336N32
private theorem r2540S2368N64 : Budget r2540Packed 2540 r2540Den 2368 64 100 := @join r2540Packed 2540 r2540Den 2368 32 32 50 50 r2540S2368N32 r2540S2400N32
private theorem r2540S2432N64 : Budget r2540Packed 2540 r2540Den 2432 64 63 := @join r2540Packed 2540 r2540Den 2432 32 32 36 27 r2540S2432N32 r2540S2464N32
private theorem r2540S2496N64 : Budget r2540Packed 2540 r2540Den 2496 64 103 := @join r2540Packed 2540 r2540Den 2496 32 32 45 58 r2540S2496N32 r2540S2528N32
private theorem r2540S2560N64 : Budget r2540Packed 2540 r2540Den 2560 64 196 := @join r2540Packed 2540 r2540Den 2560 32 32 87 109 r2540S2560N32 r2540S2592N32
private theorem r2540S2624N64 : Budget r2540Packed 2540 r2540Den 2624 64 454 := @join r2540Packed 2540 r2540Den 2624 32 32 203 251 r2540S2624N32 r2540S2656N32
private theorem r2540S2304N128 : Budget r2540Packed 2540 r2540Den 2304 128 104 := @join r2540Packed 2540 r2540Den 2304 64 64 4 100 r2540S2304N64 r2540S2368N64
private theorem r2540S2432N128 : Budget r2540Packed 2540 r2540Den 2432 128 166 := @join r2540Packed 2540 r2540Den 2432 64 64 63 103 r2540S2432N64 r2540S2496N64
private theorem r2540S2560N128 : Budget r2540Packed 2540 r2540Den 2560 128 650 := @join r2540Packed 2540 r2540Den 2560 64 64 196 454 r2540S2560N64 r2540S2624N64
private theorem r2540S2304N256 : Budget r2540Packed 2540 r2540Den 2304 256 270 := @join r2540Packed 2540 r2540Den 2304 128 128 104 166 r2540S2304N128 r2540S2432N128
private theorem r2540S2560N148 : Budget r2540Packed 2540 r2540Den 2560 148 654 := @join r2540Packed 2540 r2540Den 2560 128 20 650 4 r2540S2560N128 r2540S2688N20
private theorem r2540S2304N404 : Budget r2540Packed 2540 r2540Den 2304 404 924 := @join r2540Packed 2540 r2540Den 2304 256 148 270 654 r2540S2304N256 r2540S2560N148
theorem r2540Part3 : Budget r2540Packed 2540 r2540Den 2304 404 924 := r2540S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
