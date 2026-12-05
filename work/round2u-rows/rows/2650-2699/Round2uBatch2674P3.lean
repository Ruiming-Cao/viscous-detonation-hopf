import Round2uBatch2674Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2674G144 : Budget r2674Packed 2674 r2674Den 2304 16 1 := by decide +kernel
private theorem r2674G145 : Budget r2674Packed 2674 r2674Den 2320 16 1 := by decide +kernel
private theorem r2674G146 : Budget r2674Packed 2674 r2674Den 2336 16 1 := by decide +kernel
private theorem r2674G147 : Budget r2674Packed 2674 r2674Den 2352 16 1 := by decide +kernel
private theorem r2674G148 : Budget r2674Packed 2674 r2674Den 2368 16 2 := by decide +kernel
private theorem r2674G149 : Budget r2674Packed 2674 r2674Den 2384 16 117 := by decide +kernel
private theorem r2674G150 : Budget r2674Packed 2674 r2674Den 2400 16 74 := by decide +kernel
private theorem r2674G151 : Budget r2674Packed 2674 r2674Den 2416 16 36 := by decide +kernel
private theorem r2674G152 : Budget r2674Packed 2674 r2674Den 2432 16 68 := by decide +kernel
private theorem r2674G153 : Budget r2674Packed 2674 r2674Den 2448 16 59 := by decide +kernel
private theorem r2674G154 : Budget r2674Packed 2674 r2674Den 2464 16 28 := by decide +kernel
private theorem r2674G155 : Budget r2674Packed 2674 r2674Den 2480 16 20 := by decide +kernel
private theorem r2674G156 : Budget r2674Packed 2674 r2674Den 2496 16 50 := by decide +kernel
private theorem r2674G157 : Budget r2674Packed 2674 r2674Den 2512 16 65 := by decide +kernel
private theorem r2674G158 : Budget r2674Packed 2674 r2674Den 2528 16 60 := by decide +kernel
private theorem r2674G159 : Budget r2674Packed 2674 r2674Den 2544 16 47 := by decide +kernel
private theorem r2674G160 : Budget r2674Packed 2674 r2674Den 2560 16 116 := by decide +kernel
private theorem r2674G161 : Budget r2674Packed 2674 r2674Den 2576 16 74 := by decide +kernel
private theorem r2674G162 : Budget r2674Packed 2674 r2674Den 2592 16 158 := by decide +kernel
private theorem r2674G163 : Budget r2674Packed 2674 r2674Den 2608 16 183 := by decide +kernel
private theorem r2674G164 : Budget r2674Packed 2674 r2674Den 2624 16 258 := by decide +kernel
private theorem r2674G165 : Budget r2674Packed 2674 r2674Den 2640 16 222 := by decide +kernel
private theorem r2674G166 : Budget r2674Packed 2674 r2674Den 2656 16 306 := by decide +kernel
private theorem r2674G167 : Budget r2674Packed 2674 r2674Den 2672 16 312 := by decide +kernel
private theorem r2674G168 : Budget r2674Packed 2674 r2674Den 2688 16 10 := by decide +kernel
private theorem r2674G169 : Budget r2674Packed 2674 r2674Den 2704 4 0 := by decide +kernel
private theorem r2674S2304N32 : Budget r2674Packed 2674 r2674Den 2304 32 2 := @join r2674Packed 2674 r2674Den 2304 16 16 1 1 r2674G144 r2674G145
private theorem r2674S2336N32 : Budget r2674Packed 2674 r2674Den 2336 32 2 := @join r2674Packed 2674 r2674Den 2336 16 16 1 1 r2674G146 r2674G147
private theorem r2674S2368N32 : Budget r2674Packed 2674 r2674Den 2368 32 119 := @join r2674Packed 2674 r2674Den 2368 16 16 2 117 r2674G148 r2674G149
private theorem r2674S2400N32 : Budget r2674Packed 2674 r2674Den 2400 32 110 := @join r2674Packed 2674 r2674Den 2400 16 16 74 36 r2674G150 r2674G151
private theorem r2674S2432N32 : Budget r2674Packed 2674 r2674Den 2432 32 127 := @join r2674Packed 2674 r2674Den 2432 16 16 68 59 r2674G152 r2674G153
private theorem r2674S2464N32 : Budget r2674Packed 2674 r2674Den 2464 32 48 := @join r2674Packed 2674 r2674Den 2464 16 16 28 20 r2674G154 r2674G155
private theorem r2674S2496N32 : Budget r2674Packed 2674 r2674Den 2496 32 115 := @join r2674Packed 2674 r2674Den 2496 16 16 50 65 r2674G156 r2674G157
private theorem r2674S2528N32 : Budget r2674Packed 2674 r2674Den 2528 32 107 := @join r2674Packed 2674 r2674Den 2528 16 16 60 47 r2674G158 r2674G159
private theorem r2674S2560N32 : Budget r2674Packed 2674 r2674Den 2560 32 190 := @join r2674Packed 2674 r2674Den 2560 16 16 116 74 r2674G160 r2674G161
private theorem r2674S2592N32 : Budget r2674Packed 2674 r2674Den 2592 32 341 := @join r2674Packed 2674 r2674Den 2592 16 16 158 183 r2674G162 r2674G163
private theorem r2674S2624N32 : Budget r2674Packed 2674 r2674Den 2624 32 480 := @join r2674Packed 2674 r2674Den 2624 16 16 258 222 r2674G164 r2674G165
private theorem r2674S2656N32 : Budget r2674Packed 2674 r2674Den 2656 32 618 := @join r2674Packed 2674 r2674Den 2656 16 16 306 312 r2674G166 r2674G167
private theorem r2674S2688N20 : Budget r2674Packed 2674 r2674Den 2688 20 10 := @join r2674Packed 2674 r2674Den 2688 16 4 10 0 r2674G168 r2674G169
private theorem r2674S2304N64 : Budget r2674Packed 2674 r2674Den 2304 64 4 := @join r2674Packed 2674 r2674Den 2304 32 32 2 2 r2674S2304N32 r2674S2336N32
private theorem r2674S2368N64 : Budget r2674Packed 2674 r2674Den 2368 64 229 := @join r2674Packed 2674 r2674Den 2368 32 32 119 110 r2674S2368N32 r2674S2400N32
private theorem r2674S2432N64 : Budget r2674Packed 2674 r2674Den 2432 64 175 := @join r2674Packed 2674 r2674Den 2432 32 32 127 48 r2674S2432N32 r2674S2464N32
private theorem r2674S2496N64 : Budget r2674Packed 2674 r2674Den 2496 64 222 := @join r2674Packed 2674 r2674Den 2496 32 32 115 107 r2674S2496N32 r2674S2528N32
private theorem r2674S2560N64 : Budget r2674Packed 2674 r2674Den 2560 64 531 := @join r2674Packed 2674 r2674Den 2560 32 32 190 341 r2674S2560N32 r2674S2592N32
private theorem r2674S2624N64 : Budget r2674Packed 2674 r2674Den 2624 64 1098 := @join r2674Packed 2674 r2674Den 2624 32 32 480 618 r2674S2624N32 r2674S2656N32
private theorem r2674S2304N128 : Budget r2674Packed 2674 r2674Den 2304 128 233 := @join r2674Packed 2674 r2674Den 2304 64 64 4 229 r2674S2304N64 r2674S2368N64
private theorem r2674S2432N128 : Budget r2674Packed 2674 r2674Den 2432 128 397 := @join r2674Packed 2674 r2674Den 2432 64 64 175 222 r2674S2432N64 r2674S2496N64
private theorem r2674S2560N128 : Budget r2674Packed 2674 r2674Den 2560 128 1629 := @join r2674Packed 2674 r2674Den 2560 64 64 531 1098 r2674S2560N64 r2674S2624N64
private theorem r2674S2304N256 : Budget r2674Packed 2674 r2674Den 2304 256 630 := @join r2674Packed 2674 r2674Den 2304 128 128 233 397 r2674S2304N128 r2674S2432N128
private theorem r2674S2560N148 : Budget r2674Packed 2674 r2674Den 2560 148 1639 := @join r2674Packed 2674 r2674Den 2560 128 20 1629 10 r2674S2560N128 r2674S2688N20
private theorem r2674S2304N404 : Budget r2674Packed 2674 r2674Den 2304 404 2269 := @join r2674Packed 2674 r2674Den 2304 256 148 630 1639 r2674S2304N256 r2674S2560N148
theorem r2674Part3 : Budget r2674Packed 2674 r2674Den 2304 404 2269 := r2674S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
