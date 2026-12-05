import Round2uBatch2384Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2384G144 : Budget r2384Packed 2384 r2384Den 2304 16 1 := by decide +kernel
private theorem r2384G145 : Budget r2384Packed 2384 r2384Den 2320 16 1 := by decide +kernel
private theorem r2384G146 : Budget r2384Packed 2384 r2384Den 2336 16 1 := by decide +kernel
private theorem r2384G147 : Budget r2384Packed 2384 r2384Den 2352 16 1 := by decide +kernel
private theorem r2384G148 : Budget r2384Packed 2384 r2384Den 2368 16 6 := by decide +kernel
private theorem r2384G149 : Budget r2384Packed 2384 r2384Den 2384 16 9 := by decide +kernel
private theorem r2384G150 : Budget r2384Packed 2384 r2384Den 2400 16 8 := by decide +kernel
private theorem r2384G151 : Budget r2384Packed 2384 r2384Den 2416 16 6 := by decide +kernel
private theorem r2384G152 : Budget r2384Packed 2384 r2384Den 2432 16 8 := by decide +kernel
private theorem r2384G153 : Budget r2384Packed 2384 r2384Den 2448 16 6 := by decide +kernel
private theorem r2384G154 : Budget r2384Packed 2384 r2384Den 2464 16 5 := by decide +kernel
private theorem r2384G155 : Budget r2384Packed 2384 r2384Den 2480 16 5 := by decide +kernel
private theorem r2384G156 : Budget r2384Packed 2384 r2384Den 2496 16 7 := by decide +kernel
private theorem r2384G157 : Budget r2384Packed 2384 r2384Den 2512 16 5 := by decide +kernel
private theorem r2384G158 : Budget r2384Packed 2384 r2384Den 2528 16 7 := by decide +kernel
private theorem r2384G159 : Budget r2384Packed 2384 r2384Den 2544 16 10 := by decide +kernel
private theorem r2384G160 : Budget r2384Packed 2384 r2384Den 2560 16 14 := by decide +kernel
private theorem r2384G161 : Budget r2384Packed 2384 r2384Den 2576 16 12 := by decide +kernel
private theorem r2384G162 : Budget r2384Packed 2384 r2384Den 2592 16 13 := by decide +kernel
private theorem r2384G163 : Budget r2384Packed 2384 r2384Den 2608 16 27 := by decide +kernel
private theorem r2384G164 : Budget r2384Packed 2384 r2384Den 2624 16 20 := by decide +kernel
private theorem r2384G165 : Budget r2384Packed 2384 r2384Den 2640 16 38 := by decide +kernel
private theorem r2384G166 : Budget r2384Packed 2384 r2384Den 2656 16 50 := by decide +kernel
private theorem r2384G167 : Budget r2384Packed 2384 r2384Den 2672 16 26 := by decide +kernel
private theorem r2384G168 : Budget r2384Packed 2384 r2384Den 2688 16 1 := by decide +kernel
private theorem r2384G169 : Budget r2384Packed 2384 r2384Den 2704 4 0 := by decide +kernel
private theorem r2384S2304N32 : Budget r2384Packed 2384 r2384Den 2304 32 2 := @join r2384Packed 2384 r2384Den 2304 16 16 1 1 r2384G144 r2384G145
private theorem r2384S2336N32 : Budget r2384Packed 2384 r2384Den 2336 32 2 := @join r2384Packed 2384 r2384Den 2336 16 16 1 1 r2384G146 r2384G147
private theorem r2384S2368N32 : Budget r2384Packed 2384 r2384Den 2368 32 15 := @join r2384Packed 2384 r2384Den 2368 16 16 6 9 r2384G148 r2384G149
private theorem r2384S2400N32 : Budget r2384Packed 2384 r2384Den 2400 32 14 := @join r2384Packed 2384 r2384Den 2400 16 16 8 6 r2384G150 r2384G151
private theorem r2384S2432N32 : Budget r2384Packed 2384 r2384Den 2432 32 14 := @join r2384Packed 2384 r2384Den 2432 16 16 8 6 r2384G152 r2384G153
private theorem r2384S2464N32 : Budget r2384Packed 2384 r2384Den 2464 32 10 := @join r2384Packed 2384 r2384Den 2464 16 16 5 5 r2384G154 r2384G155
private theorem r2384S2496N32 : Budget r2384Packed 2384 r2384Den 2496 32 12 := @join r2384Packed 2384 r2384Den 2496 16 16 7 5 r2384G156 r2384G157
private theorem r2384S2528N32 : Budget r2384Packed 2384 r2384Den 2528 32 17 := @join r2384Packed 2384 r2384Den 2528 16 16 7 10 r2384G158 r2384G159
private theorem r2384S2560N32 : Budget r2384Packed 2384 r2384Den 2560 32 26 := @join r2384Packed 2384 r2384Den 2560 16 16 14 12 r2384G160 r2384G161
private theorem r2384S2592N32 : Budget r2384Packed 2384 r2384Den 2592 32 40 := @join r2384Packed 2384 r2384Den 2592 16 16 13 27 r2384G162 r2384G163
private theorem r2384S2624N32 : Budget r2384Packed 2384 r2384Den 2624 32 58 := @join r2384Packed 2384 r2384Den 2624 16 16 20 38 r2384G164 r2384G165
private theorem r2384S2656N32 : Budget r2384Packed 2384 r2384Den 2656 32 76 := @join r2384Packed 2384 r2384Den 2656 16 16 50 26 r2384G166 r2384G167
private theorem r2384S2688N20 : Budget r2384Packed 2384 r2384Den 2688 20 1 := @join r2384Packed 2384 r2384Den 2688 16 4 1 0 r2384G168 r2384G169
private theorem r2384S2304N64 : Budget r2384Packed 2384 r2384Den 2304 64 4 := @join r2384Packed 2384 r2384Den 2304 32 32 2 2 r2384S2304N32 r2384S2336N32
private theorem r2384S2368N64 : Budget r2384Packed 2384 r2384Den 2368 64 29 := @join r2384Packed 2384 r2384Den 2368 32 32 15 14 r2384S2368N32 r2384S2400N32
private theorem r2384S2432N64 : Budget r2384Packed 2384 r2384Den 2432 64 24 := @join r2384Packed 2384 r2384Den 2432 32 32 14 10 r2384S2432N32 r2384S2464N32
private theorem r2384S2496N64 : Budget r2384Packed 2384 r2384Den 2496 64 29 := @join r2384Packed 2384 r2384Den 2496 32 32 12 17 r2384S2496N32 r2384S2528N32
private theorem r2384S2560N64 : Budget r2384Packed 2384 r2384Den 2560 64 66 := @join r2384Packed 2384 r2384Den 2560 32 32 26 40 r2384S2560N32 r2384S2592N32
private theorem r2384S2624N64 : Budget r2384Packed 2384 r2384Den 2624 64 134 := @join r2384Packed 2384 r2384Den 2624 32 32 58 76 r2384S2624N32 r2384S2656N32
private theorem r2384S2304N128 : Budget r2384Packed 2384 r2384Den 2304 128 33 := @join r2384Packed 2384 r2384Den 2304 64 64 4 29 r2384S2304N64 r2384S2368N64
private theorem r2384S2432N128 : Budget r2384Packed 2384 r2384Den 2432 128 53 := @join r2384Packed 2384 r2384Den 2432 64 64 24 29 r2384S2432N64 r2384S2496N64
private theorem r2384S2560N128 : Budget r2384Packed 2384 r2384Den 2560 128 200 := @join r2384Packed 2384 r2384Den 2560 64 64 66 134 r2384S2560N64 r2384S2624N64
private theorem r2384S2304N256 : Budget r2384Packed 2384 r2384Den 2304 256 86 := @join r2384Packed 2384 r2384Den 2304 128 128 33 53 r2384S2304N128 r2384S2432N128
private theorem r2384S2560N148 : Budget r2384Packed 2384 r2384Den 2560 148 201 := @join r2384Packed 2384 r2384Den 2560 128 20 200 1 r2384S2560N128 r2384S2688N20
private theorem r2384S2304N404 : Budget r2384Packed 2384 r2384Den 2304 404 287 := @join r2384Packed 2384 r2384Den 2304 256 148 86 201 r2384S2304N256 r2384S2560N148
theorem r2384Part3 : Budget r2384Packed 2384 r2384Den 2304 404 287 := r2384S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
