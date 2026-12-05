import Round2uBatch2681Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2681G144 : Budget r2681Packed 2681 r2681Den 2304 16 1 := by decide +kernel
private theorem r2681G145 : Budget r2681Packed 2681 r2681Den 2320 16 1 := by decide +kernel
private theorem r2681G146 : Budget r2681Packed 2681 r2681Den 2336 16 1 := by decide +kernel
private theorem r2681G147 : Budget r2681Packed 2681 r2681Den 2352 16 1 := by decide +kernel
private theorem r2681G148 : Budget r2681Packed 2681 r2681Den 2368 16 1 := by decide +kernel
private theorem r2681G149 : Budget r2681Packed 2681 r2681Den 2384 16 48 := by decide +kernel
private theorem r2681G150 : Budget r2681Packed 2681 r2681Den 2400 16 32 := by decide +kernel
private theorem r2681G151 : Budget r2681Packed 2681 r2681Den 2416 16 12 := by decide +kernel
private theorem r2681G152 : Budget r2681Packed 2681 r2681Den 2432 16 22 := by decide +kernel
private theorem r2681G153 : Budget r2681Packed 2681 r2681Den 2448 16 21 := by decide +kernel
private theorem r2681G154 : Budget r2681Packed 2681 r2681Den 2464 16 20 := by decide +kernel
private theorem r2681G155 : Budget r2681Packed 2681 r2681Den 2480 16 9 := by decide +kernel
private theorem r2681G156 : Budget r2681Packed 2681 r2681Den 2496 16 19 := by decide +kernel
private theorem r2681G157 : Budget r2681Packed 2681 r2681Den 2512 16 21 := by decide +kernel
private theorem r2681G158 : Budget r2681Packed 2681 r2681Den 2528 16 29 := by decide +kernel
private theorem r2681G159 : Budget r2681Packed 2681 r2681Den 2544 16 34 := by decide +kernel
private theorem r2681G160 : Budget r2681Packed 2681 r2681Den 2560 16 41 := by decide +kernel
private theorem r2681G161 : Budget r2681Packed 2681 r2681Den 2576 16 43 := by decide +kernel
private theorem r2681G162 : Budget r2681Packed 2681 r2681Den 2592 16 65 := by decide +kernel
private theorem r2681G163 : Budget r2681Packed 2681 r2681Den 2608 16 62 := by decide +kernel
private theorem r2681G164 : Budget r2681Packed 2681 r2681Den 2624 16 60 := by decide +kernel
private theorem r2681G165 : Budget r2681Packed 2681 r2681Den 2640 16 85 := by decide +kernel
private theorem r2681G166 : Budget r2681Packed 2681 r2681Den 2656 16 155 := by decide +kernel
private theorem r2681G167 : Budget r2681Packed 2681 r2681Den 2672 16 143 := by decide +kernel
private theorem r2681G168 : Budget r2681Packed 2681 r2681Den 2688 16 3 := by decide +kernel
private theorem r2681G169 : Budget r2681Packed 2681 r2681Den 2704 4 0 := by decide +kernel
private theorem r2681S2304N32 : Budget r2681Packed 2681 r2681Den 2304 32 2 := @join r2681Packed 2681 r2681Den 2304 16 16 1 1 r2681G144 r2681G145
private theorem r2681S2336N32 : Budget r2681Packed 2681 r2681Den 2336 32 2 := @join r2681Packed 2681 r2681Den 2336 16 16 1 1 r2681G146 r2681G147
private theorem r2681S2368N32 : Budget r2681Packed 2681 r2681Den 2368 32 49 := @join r2681Packed 2681 r2681Den 2368 16 16 1 48 r2681G148 r2681G149
private theorem r2681S2400N32 : Budget r2681Packed 2681 r2681Den 2400 32 44 := @join r2681Packed 2681 r2681Den 2400 16 16 32 12 r2681G150 r2681G151
private theorem r2681S2432N32 : Budget r2681Packed 2681 r2681Den 2432 32 43 := @join r2681Packed 2681 r2681Den 2432 16 16 22 21 r2681G152 r2681G153
private theorem r2681S2464N32 : Budget r2681Packed 2681 r2681Den 2464 32 29 := @join r2681Packed 2681 r2681Den 2464 16 16 20 9 r2681G154 r2681G155
private theorem r2681S2496N32 : Budget r2681Packed 2681 r2681Den 2496 32 40 := @join r2681Packed 2681 r2681Den 2496 16 16 19 21 r2681G156 r2681G157
private theorem r2681S2528N32 : Budget r2681Packed 2681 r2681Den 2528 32 63 := @join r2681Packed 2681 r2681Den 2528 16 16 29 34 r2681G158 r2681G159
private theorem r2681S2560N32 : Budget r2681Packed 2681 r2681Den 2560 32 84 := @join r2681Packed 2681 r2681Den 2560 16 16 41 43 r2681G160 r2681G161
private theorem r2681S2592N32 : Budget r2681Packed 2681 r2681Den 2592 32 127 := @join r2681Packed 2681 r2681Den 2592 16 16 65 62 r2681G162 r2681G163
private theorem r2681S2624N32 : Budget r2681Packed 2681 r2681Den 2624 32 145 := @join r2681Packed 2681 r2681Den 2624 16 16 60 85 r2681G164 r2681G165
private theorem r2681S2656N32 : Budget r2681Packed 2681 r2681Den 2656 32 298 := @join r2681Packed 2681 r2681Den 2656 16 16 155 143 r2681G166 r2681G167
private theorem r2681S2688N20 : Budget r2681Packed 2681 r2681Den 2688 20 3 := @join r2681Packed 2681 r2681Den 2688 16 4 3 0 r2681G168 r2681G169
private theorem r2681S2304N64 : Budget r2681Packed 2681 r2681Den 2304 64 4 := @join r2681Packed 2681 r2681Den 2304 32 32 2 2 r2681S2304N32 r2681S2336N32
private theorem r2681S2368N64 : Budget r2681Packed 2681 r2681Den 2368 64 93 := @join r2681Packed 2681 r2681Den 2368 32 32 49 44 r2681S2368N32 r2681S2400N32
private theorem r2681S2432N64 : Budget r2681Packed 2681 r2681Den 2432 64 72 := @join r2681Packed 2681 r2681Den 2432 32 32 43 29 r2681S2432N32 r2681S2464N32
private theorem r2681S2496N64 : Budget r2681Packed 2681 r2681Den 2496 64 103 := @join r2681Packed 2681 r2681Den 2496 32 32 40 63 r2681S2496N32 r2681S2528N32
private theorem r2681S2560N64 : Budget r2681Packed 2681 r2681Den 2560 64 211 := @join r2681Packed 2681 r2681Den 2560 32 32 84 127 r2681S2560N32 r2681S2592N32
private theorem r2681S2624N64 : Budget r2681Packed 2681 r2681Den 2624 64 443 := @join r2681Packed 2681 r2681Den 2624 32 32 145 298 r2681S2624N32 r2681S2656N32
private theorem r2681S2304N128 : Budget r2681Packed 2681 r2681Den 2304 128 97 := @join r2681Packed 2681 r2681Den 2304 64 64 4 93 r2681S2304N64 r2681S2368N64
private theorem r2681S2432N128 : Budget r2681Packed 2681 r2681Den 2432 128 175 := @join r2681Packed 2681 r2681Den 2432 64 64 72 103 r2681S2432N64 r2681S2496N64
private theorem r2681S2560N128 : Budget r2681Packed 2681 r2681Den 2560 128 654 := @join r2681Packed 2681 r2681Den 2560 64 64 211 443 r2681S2560N64 r2681S2624N64
private theorem r2681S2304N256 : Budget r2681Packed 2681 r2681Den 2304 256 272 := @join r2681Packed 2681 r2681Den 2304 128 128 97 175 r2681S2304N128 r2681S2432N128
private theorem r2681S2560N148 : Budget r2681Packed 2681 r2681Den 2560 148 657 := @join r2681Packed 2681 r2681Den 2560 128 20 654 3 r2681S2560N128 r2681S2688N20
private theorem r2681S2304N404 : Budget r2681Packed 2681 r2681Den 2304 404 929 := @join r2681Packed 2681 r2681Den 2304 256 148 272 657 r2681S2304N256 r2681S2560N148
theorem r2681Part3 : Budget r2681Packed 2681 r2681Den 2304 404 929 := r2681S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
