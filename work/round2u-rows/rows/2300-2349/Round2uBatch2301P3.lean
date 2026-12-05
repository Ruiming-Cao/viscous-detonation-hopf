import Round2uBatch2301Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2301G144 : Budget r2301Packed 2301 r2301Den 2304 16 19 := by decide +kernel
private theorem r2301G145 : Budget r2301Packed 2301 r2301Den 2320 16 18 := by decide +kernel
private theorem r2301G146 : Budget r2301Packed 2301 r2301Den 2336 16 7 := by decide +kernel
private theorem r2301G147 : Budget r2301Packed 2301 r2301Den 2352 16 7 := by decide +kernel
private theorem r2301G148 : Budget r2301Packed 2301 r2301Den 2368 16 6 := by decide +kernel
private theorem r2301G149 : Budget r2301Packed 2301 r2301Den 2384 16 4 := by decide +kernel
private theorem r2301G150 : Budget r2301Packed 2301 r2301Den 2400 16 3 := by decide +kernel
private theorem r2301G151 : Budget r2301Packed 2301 r2301Den 2416 16 3 := by decide +kernel
private theorem r2301G152 : Budget r2301Packed 2301 r2301Den 2432 16 2 := by decide +kernel
private theorem r2301G153 : Budget r2301Packed 2301 r2301Den 2448 16 1 := by decide +kernel
private theorem r2301G154 : Budget r2301Packed 2301 r2301Den 2464 16 2 := by decide +kernel
private theorem r2301G155 : Budget r2301Packed 2301 r2301Den 2480 16 2 := by decide +kernel
private theorem r2301G156 : Budget r2301Packed 2301 r2301Den 2496 16 2 := by decide +kernel
private theorem r2301G157 : Budget r2301Packed 2301 r2301Den 2512 16 2 := by decide +kernel
private theorem r2301G158 : Budget r2301Packed 2301 r2301Den 2528 16 3 := by decide +kernel
private theorem r2301G159 : Budget r2301Packed 2301 r2301Den 2544 16 4 := by decide +kernel
private theorem r2301G160 : Budget r2301Packed 2301 r2301Den 2560 16 3 := by decide +kernel
private theorem r2301G161 : Budget r2301Packed 2301 r2301Den 2576 16 7 := by decide +kernel
private theorem r2301G162 : Budget r2301Packed 2301 r2301Den 2592 16 4 := by decide +kernel
private theorem r2301G163 : Budget r2301Packed 2301 r2301Den 2608 16 7 := by decide +kernel
private theorem r2301G164 : Budget r2301Packed 2301 r2301Den 2624 16 10 := by decide +kernel
private theorem r2301G165 : Budget r2301Packed 2301 r2301Den 2640 16 20 := by decide +kernel
private theorem r2301G166 : Budget r2301Packed 2301 r2301Den 2656 16 14 := by decide +kernel
private theorem r2301G167 : Budget r2301Packed 2301 r2301Den 2672 16 12 := by decide +kernel
private theorem r2301G168 : Budget r2301Packed 2301 r2301Den 2688 16 1 := by decide +kernel
private theorem r2301G169 : Budget r2301Packed 2301 r2301Den 2704 4 0 := by decide +kernel
private theorem r2301S2304N32 : Budget r2301Packed 2301 r2301Den 2304 32 37 := @join r2301Packed 2301 r2301Den 2304 16 16 19 18 r2301G144 r2301G145
private theorem r2301S2336N32 : Budget r2301Packed 2301 r2301Den 2336 32 14 := @join r2301Packed 2301 r2301Den 2336 16 16 7 7 r2301G146 r2301G147
private theorem r2301S2368N32 : Budget r2301Packed 2301 r2301Den 2368 32 10 := @join r2301Packed 2301 r2301Den 2368 16 16 6 4 r2301G148 r2301G149
private theorem r2301S2400N32 : Budget r2301Packed 2301 r2301Den 2400 32 6 := @join r2301Packed 2301 r2301Den 2400 16 16 3 3 r2301G150 r2301G151
private theorem r2301S2432N32 : Budget r2301Packed 2301 r2301Den 2432 32 3 := @join r2301Packed 2301 r2301Den 2432 16 16 2 1 r2301G152 r2301G153
private theorem r2301S2464N32 : Budget r2301Packed 2301 r2301Den 2464 32 4 := @join r2301Packed 2301 r2301Den 2464 16 16 2 2 r2301G154 r2301G155
private theorem r2301S2496N32 : Budget r2301Packed 2301 r2301Den 2496 32 4 := @join r2301Packed 2301 r2301Den 2496 16 16 2 2 r2301G156 r2301G157
private theorem r2301S2528N32 : Budget r2301Packed 2301 r2301Den 2528 32 7 := @join r2301Packed 2301 r2301Den 2528 16 16 3 4 r2301G158 r2301G159
private theorem r2301S2560N32 : Budget r2301Packed 2301 r2301Den 2560 32 10 := @join r2301Packed 2301 r2301Den 2560 16 16 3 7 r2301G160 r2301G161
private theorem r2301S2592N32 : Budget r2301Packed 2301 r2301Den 2592 32 11 := @join r2301Packed 2301 r2301Den 2592 16 16 4 7 r2301G162 r2301G163
private theorem r2301S2624N32 : Budget r2301Packed 2301 r2301Den 2624 32 30 := @join r2301Packed 2301 r2301Den 2624 16 16 10 20 r2301G164 r2301G165
private theorem r2301S2656N32 : Budget r2301Packed 2301 r2301Den 2656 32 26 := @join r2301Packed 2301 r2301Den 2656 16 16 14 12 r2301G166 r2301G167
private theorem r2301S2688N20 : Budget r2301Packed 2301 r2301Den 2688 20 1 := @join r2301Packed 2301 r2301Den 2688 16 4 1 0 r2301G168 r2301G169
private theorem r2301S2304N64 : Budget r2301Packed 2301 r2301Den 2304 64 51 := @join r2301Packed 2301 r2301Den 2304 32 32 37 14 r2301S2304N32 r2301S2336N32
private theorem r2301S2368N64 : Budget r2301Packed 2301 r2301Den 2368 64 16 := @join r2301Packed 2301 r2301Den 2368 32 32 10 6 r2301S2368N32 r2301S2400N32
private theorem r2301S2432N64 : Budget r2301Packed 2301 r2301Den 2432 64 7 := @join r2301Packed 2301 r2301Den 2432 32 32 3 4 r2301S2432N32 r2301S2464N32
private theorem r2301S2496N64 : Budget r2301Packed 2301 r2301Den 2496 64 11 := @join r2301Packed 2301 r2301Den 2496 32 32 4 7 r2301S2496N32 r2301S2528N32
private theorem r2301S2560N64 : Budget r2301Packed 2301 r2301Den 2560 64 21 := @join r2301Packed 2301 r2301Den 2560 32 32 10 11 r2301S2560N32 r2301S2592N32
private theorem r2301S2624N64 : Budget r2301Packed 2301 r2301Den 2624 64 56 := @join r2301Packed 2301 r2301Den 2624 32 32 30 26 r2301S2624N32 r2301S2656N32
private theorem r2301S2304N128 : Budget r2301Packed 2301 r2301Den 2304 128 67 := @join r2301Packed 2301 r2301Den 2304 64 64 51 16 r2301S2304N64 r2301S2368N64
private theorem r2301S2432N128 : Budget r2301Packed 2301 r2301Den 2432 128 18 := @join r2301Packed 2301 r2301Den 2432 64 64 7 11 r2301S2432N64 r2301S2496N64
private theorem r2301S2560N128 : Budget r2301Packed 2301 r2301Den 2560 128 77 := @join r2301Packed 2301 r2301Den 2560 64 64 21 56 r2301S2560N64 r2301S2624N64
private theorem r2301S2304N256 : Budget r2301Packed 2301 r2301Den 2304 256 85 := @join r2301Packed 2301 r2301Den 2304 128 128 67 18 r2301S2304N128 r2301S2432N128
private theorem r2301S2560N148 : Budget r2301Packed 2301 r2301Den 2560 148 78 := @join r2301Packed 2301 r2301Den 2560 128 20 77 1 r2301S2560N128 r2301S2688N20
private theorem r2301S2304N404 : Budget r2301Packed 2301 r2301Den 2304 404 163 := @join r2301Packed 2301 r2301Den 2304 256 148 85 78 r2301S2304N256 r2301S2560N148
theorem r2301Part3 : Budget r2301Packed 2301 r2301Den 2304 404 163 := r2301S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
